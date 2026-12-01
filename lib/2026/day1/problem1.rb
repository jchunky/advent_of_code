module Year2026
  module Day1
    class Problem1 < Problem
      def self.test_input
        "57
        57
        55
        57
        76
        78
        57
        45
        43
        78
        43
        76
        43
        78
        57
        45
        57
        76
        43
        43
        76
"
      end

      def self.test_result
        186276
      end

      def result
        lines
          .map(&:to_i)
          .tally
          .sort_by { |_, frequency| frequency }
          .last(3)
          .map { |value, _| value }
          .reduce(&:*)
      end
    end
  end
end
