module Year2018
  module Day5
    class Problem1 < Problem
      def self.test_input
        "dabAcCaCBAcCcaDA"
      end

      def self.test_result
        10
      end

      def result
        s = lines.first.chars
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
