# じゃんけん＋あっち向いてホイゲーム

hands = ["グー", "チョキ", "パー"]
directions = ["上", "下", "左", "右"]

puts "じゃんけん＋あっち向いてホイゲームを開始します！"

loop do
  # ===== じゃんけん =====
  player_hand = nil
  loop do
    puts "\nじゃんけん：0:グー, 1:チョキ, 2:パー"
    print "あなたの手を入力してください（0~2）："
    player_hand = gets.chomp
    if ["0", "1", "2"].include?(player_hand)
      player_hand = player_hand.to_i
      break
    else
      puts "0~2の数字を入力してください"
    end
  end

  computer_hand = rand(0..2)
  puts "相手の手は #{hands[computer_hand]} でした"

  # 勝敗判定
  if player_hand == computer_hand
    puts "あいこです。もう一度！"
    next
  elsif (player_hand == 0 && computer_hand == 1) ||
        (player_hand == 1 && computer_hand == 2) ||
        (player_hand == 2 && computer_hand == 0)
    winner = "player"
    puts "あなたの勝ち！"
  else
    winner = "computer"
    puts "あなたの負け！"
  end

  # ===== あっち向いてホイ =====
  puts "\nあっち向いてホイ！"
  player_dir = nil
  loop do
    puts "方向：0:上, 1:下, 2:左, 3:右"
    print "あなたの方向を入力してください（0~3）："
    player_dir = gets.chomp
    if ["0","1","2","3"].include?(player_dir)
      player_dir = player_dir.to_i
      break
    else
      puts "0~3の数字を入力してください"
    end
  end

  computer_dir = rand(0..3)
  puts "相手は #{directions[computer_dir]} を向きました"

  # 勝敗判定
  if winner == "player"
    if player_dir == computer_dir
      puts "あなたの勝ち！ゲーム終了"
      break
    else
      puts "勝負つかず。じゃんけんに戻ります"
    end
  else
    if player_dir == computer_dir
      puts "あなたの負け…ゲーム終了"
      break
    else
      puts "勝負つかず。じゃんけんに戻ります"
    end
  end
end
