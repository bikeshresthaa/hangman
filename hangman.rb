class Hangman
  attr_reader :secret_word, :masked_word, :mask_index, :mask_map

  def initialize
    @secret_word = get_random_word
    @masked_word, @mask_index = mask_word(@secret_word)
    @mask_map = map_mask_index
  end

  def get_random_word
    words = File.readlines("words.txt", chomp: true)
    words = words.select! { |w| w.length.between?(5, 12)}
    words.sample
  end

  def mask_word(word, fraction = 0.5)
    characters = word.chars

    hide_count = [[(word.length * fraction).round, word.length - 1].min, 1].max
    hide_index = (0...characters.length).to_a.sample(hide_count)

    masked = characters
      .map.with_index { |char, i| hide_index.include?(i) ? "_" : char }
    
    [masked, hide_index]
  end

  def map_mask_index
    mapping = {}
    @mask_index.each do |mask_index|
      char = @secret_word[mask_index]
      mapping[char] ||= []
      mapping[char] << mask_index
    end
    mapping
  end

  def get_char_index(char)
    @mask_map[char]
  end

  def check_input(char)
    if @mask_map.key?(char)
      @mask_map[char]
    else
      false
    end
  end

  def unmask_word(index, char)
    @masked_word.map!.with_index do |element, i|
      index.include?(i)? char : element
    end
  end
end
