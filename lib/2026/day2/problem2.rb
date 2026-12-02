module Year2026
  module Day2
    class Problem2 < Problem
      def self.test_inputx
        "roygbvroygbvroygbv"
      end

      def self.test_result
        103
      end

      def result
        count = 0
        s = "roygbv".chars
        sort_order = s.rotate.reverse
        chars = input.strip.chars.sort_by do |c|
          sort_order.index(c)
        end
        chars.each do |c|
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
