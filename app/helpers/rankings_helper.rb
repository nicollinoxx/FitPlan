module RankingsHelper
  def ranking_medal_class(position)
    case position
    when 1 then 'fp-rank-gold'
    when 2 then 'fp-rank-silver'
    when 3 then 'fp-rank-bronze'
    end
  end
end
