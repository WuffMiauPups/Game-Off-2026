// Zum Testen in dieser Datei. Später nur EINMAL im ganzen Spiel (z. B. in IntroScene).
VAR player_name = "Patient"
VAR report_head = 0
VAR report_old = 0
VAR report_young = 0
VAR clues = 0

-> Day1

=== Day1 ===

description: Same room as yesterday.
playerthoughts: But what is that smell? Something's off...
playerthoughts: I need to know why I'm even here. I don't know anything!

Head Doctor: Welcome, {player_name}. This is your first consultation.

-> QuestionDay1_1

=== QuestionDay1_1 ===

Head Doctor: Let's begin. Do you recall anything from October 1995?

# sfx_timer: pentap

(Choice)
* [Paranoid: No, I don't know anything.]
    ~ report_head += 0
    ~ report_old += 0
    ~ report_young += 0
    -> AnswerDay1_1
* [Narcissistic: What makes you think I would tell you?]
    ~ report_head += 0
    ~ report_old -= 1
    Old Doctor: Don't get smart with us.
    ~ report_young += 1
    -> AnswerDay1_1
* [Anxious: No... please, I don't know anything!]
    ~ report_head -= 1
    ~ report_old += 1
    ~ report_young += 0
    -> AnswerDay1_1
* [Yes-Man: Yes! I... uh, know... Sorry, I think I forgot.]
    ~ report_head += 1
    ~ report_old -= 1
    ~ report_young += 1
    Young Doctor: Try to focus on your last memories...
    -> AnswerDay1_1

=== AnswerDay1_1 ===

# sfx: writing

-> QuestionDay1_2

=== QuestionDay1_2 ===

Old Doctor: On that fateful day, one of your classmates threw a party. Was he a friend of yours?

# sfx_timer: chair

(Choice)
* [Paranoid: No. Not a friend at all.]
    ~ report_head -= 1
    ~ report_old -= 1
    ~ report_young -= 1
    Head Doctor: Well, because in your testimony, you called Thomas your "friend".
    -> AnswerDay1_2
* [Narcissistic: Are you sniffing around in my private life?]
    ~ report_head += 0
    ~ report_old -= 1
    ~ report_young += 1
    Head Doctor: Well, because in your testimony, you called Thomas your "friend".
    -> AnswerDay1_2
* [Anxious: I don't know what's going on. You need to clarify!]
    ~ report_head += 0
    ~ report_old += 0
    ~ report_young += 1
    Head Doctor: Well, because in your testimony, you called Thomas your "friend".
    -> AnswerDay1_2
* [Yes-Man: Yes! I was at my friend's house.]
    ~ report_head += 1
    ~ report_old += 1
    ~ report_young += 1
    -> AnswerDay1_2

=== AnswerDay1_2 ===

Old Doctor: And you went to his parents' house. According to your testimony, it was a two-story light blue house.

-> QuestionDay1_3

=== QuestionDay1_3 ===

Young Doctor: In your testimony, you called Chloe your date for the night. Is that correct?

(Choice)
* [Paranoid: Nope, just a classmate. Not a date.]
    ~ report_head -= 1
    ~ report_old -= 1
    ~ report_young += 0
    Young Doctor: Her parents confirmed in court that you two had been dating at that point.
    -> AnswerDay1_3
* [Narcissistic: Why? Jealous? We had something going on.]
    ~ report_head += 0
    ~ report_old -= 1
    ~ report_young += 2
    -> AnswerDay1_3
* [Anxious: I... I don't know! I guess?]
    ~ report_head += 1
    ~ report_old += 0
    ~ report_young += 0
    -> AnswerDay1_3
* [Yes-Man: Yes! My date! Chloe was my date that night.]
    ~ report_head += 1
    ~ report_old += 1
    ~ report_young += 1
    -> AnswerDay1_3

=== AnswerDay1_3 ===

-> QuestionDay1_4

=== QuestionDay1_4 ===

Old Doctor: Was attacking your partner your personal choice without any influence?

(Choice)
* [Paranoid: No, I was influenced at that point.]
    ~ report_head += 2
    ~ report_old -= 1
    ~ report_young += 2
    -> AnswerDay1_4
* [Narcissistic: I couldn't stand her anymore.]
    ~ report_head -= 1
    ~ report_old += 1
    ~ report_young -= 1
    -> AnswerDay1_4
* [Anxious: I did not attack anyone! You are mistaking me for someone else!]
    ~ report_head -= 1
    ~ report_old -= 1
    ~ report_young -= 1
    -> AnswerDay1_4
* [Yes-Man: Yes, it was!]
    ~ report_head -= 2
    ~ report_old -= 2
    ~ report_young -= 2
    -> AnswerDay1_4

=== AnswerDay1_4 ===

-> QuestionDay1_5

=== QuestionDay1_5 ===

Head Doctor: Were you under the influence of alcohol or any other drugs?

(Choice)
* [Paranoid: No, I do not consume any drugs.]
    ~ report_head += 1
    ~ report_old += 1
    ~ report_young += 2
    -> AnswerDay1_5
* [Narcissistic: Is that not in your testimony as well?]
    ~ report_head -= 1
    ~ report_old -= 2
    ~ report_young += 1
    -> AnswerDay1_5
* [Anxious: It was peer pressure!]
    ~ report_head -= 1
    ~ report_old -= 1
    ~ report_young -= 1
    -> AnswerDay1_5
* [Yes-Man: Yes! I drink quite a lot.]
    ~ report_head -= 1
    ~ report_old -= 1
    ~ report_young -= 2
    Young Doctor: We asked your parents. They said they are sure you do not consume any drugs.
    -> AnswerDay1_5

=== AnswerDay1_5 ===

Head Doctor: I think that's it for today. Thank you for cooperating with us.

// Average of the three reports. Below -2: confined for all time.
{ (report_head + report_old + report_young) / 3.0 < -2: -> BadBranchDayX }

-> END

=== BadBranchDayX ===

# game_over
Head Doctor: We hoped for the truth...
Head Doctor: You will be staying here until further notice.

-> END