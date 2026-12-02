module Year2018
  module Day5
    class Problem2 < Problem
      def self.test_input
        "dabAcCaCBAcCcaDA"
      end

      def self.test_result
        4
      end

      def result
        s = lines.first
        s.downcase.chars.uniq.map do |char|
          s1 = s.chars
          s1.delete(char.downcase)
          s1.delete(char.upcase)
          react(s1)
        end.min
      end

      def react(s)
        prev = s.length
        loop do
          i = 0
          while i < s.length - 1
            if s[i] == s[i + 1].swapcase
              s.delete_at(i)
              s.delete_at(i)
            end
            i += 1
          end
          return s.length if prev == s.length
          prev = s.length
        end
      end
    end
  end
end
