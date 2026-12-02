module Year2026
  module Day2
    class Problem1 < Problem
      def self.test_input
        "vbgyor"
      end

      def self.test_result
        30
      end

      def result
        count = 0
        s = "roygbv".chars
        input.strip.chars.each do |c|
          count += 1
          s.rotate!
          while s[0] != c
            count += 1
            s.rotate!
          end
        end
        count
      end
    end
  end
end
