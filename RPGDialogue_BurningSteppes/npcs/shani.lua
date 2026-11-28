-- Sha'ni Proudtusk: the ghost of a Kargath scout, chained and killed on the altar atop Dreadmaul Rock by the ogre Krom'Grul. Voice: bibles/shani.md
local P = RPGDialogueAPI:Pack("rpgd.burningsteppes")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "shani", id = TODO_NPC("Sha'ni Proudtusk"), name = "Sha'ni Proudtusk",
  bible = "bibles/shani.md", role = "questgiver", tier = "quest",
  communities = { "dreadmaul_rock" }, temper = { "fierce", "sorrowful" }, values = { "loyal", "brave" },
  notices = { "race", "soldier" },

  impression = {
    first = "She was angrier at losing her ring than at losing her life.",
    third = "{name} found the ghost of Sha'ni Proudtusk, a Kargath scout, on the altar atop Dreadmaul Rock in the Burning Steppes.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back, my friend, and the fire burns a little less when you near. Sit with me a while." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The spirits sent you, but they not tell me I have to like you, mon." },
    { id = "g_default", text = "You can see me, mon? Then the spirits sent you, and I know by who, so sit down and listen before the fire takes my voice." },
    { id = "g_back", when = { metBefore = true }, text = "You come back to dis cursed rock. Did you find him, the ogre with my ring?" },
    { id = "g_done", when = { questDone = TODO_QUEST("Krom'Grul") }, text = "Thal'trak has my ring now, I know it, even if he threw it in the river. I can feel the rock letting go of me a little more every day, and Bwonsamdi waiting at the edge of it." },
  },

  notice = {
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear, climbing this rock for a dead troll. You make my spirit proud, cousin." },
    { id = "n_soldier", cat = "soldier", when = { class = "WARRIOR" },
      text = "You carry yourself like one of the platoon, and you'd have stood with us when the ogres came. I'm sorry you weren't here." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I be Sha'ni Proudtusk, Darkspear, scout of the Kargath Expeditionary Force, or I was, before this rock. My whole platoon was captured and slain, all except me, because their leader wanted me for some kind of ritual." },
        { id = "h_rock", tags = { "news" }, when = { questActive = TODO_QUEST("Dreadmaul Rock") },
          text = "Thal'trak sent you, didn't he, mon? My poor Thal'trak, standing at his post and staring at the road, I know he is, the same way he used to watch the tide come in at the Echo Isles." },
        { id = "h_krom", tags = { "news" }, when = { questActive = TODO_QUEST("Krom'Grul") },
          text = "Krom'Grul is somewhere in the caves and mines of this rock, and he wears my wedding nose-ring on his finger like a prize. Kill him and take it back to Thal'trak." },
        { id = "h_alliance", when = { faction = "Alliance" },
          text = "Alliance, on this rock? The dead don't keep sides, I find, so if you came to see the ogres die, you are welcome to my grave." },
      },
      again = {
        { id = "h_again", text = "What else? I got time now, more than I want." },
        { id = "h_again2", text = "Ask, mon. The fire doesn't hurt anymore, so I can talk." },
      },
      choices = {
        { text = "Your platoon never came home, Sha'ni.", next = "platoon" },
        { text = "Who led the ones who took you?", next = "krom" },
        { text = "Is there anyone I should carry word to?", next = "thaltrak" },
        { text = "What were the ogres doing up here?", next = "ritual" },
        { text = "I can feel the spirits restless here.", next = "xspirit", when = { class = { "SHAMAN", "PRIEST" } } },
        { text = "How did you meet Thal'trak?", next = "w9_met" },
        { text = "Rest easy, Sha'ni.", next = "END" },
      },
    },

    w9_met = {
      lines = { { id = "w9_met_d", text = "He tried to scout a ridge I was already scoutin', mon, and he was so loud dat I had to knock him down to keep de ogres from hearin'. He looked up at me from de dirt and asked me to marry him, and I said only if he learned to walk quiet." } },
      choices = {
        { text = "Did he learn?", next = "w9_met2" },
        { text = "That's a fine story.", next = "w9_met2" },
        { text = "Something else.", next = "BACK" },
      },
    },

    w9_met2 = {
      lines = { { id = "w9_met2_d", text = "Never, mon, not once, and I married him anyway, because a loud man be an honest man. Tell him I said dat, if you see him, and tell him to stop standin' at his post starin' at de road, because I ain't comin' down it." } },
      choices = {
        { text = "I'll tell him gently.", next = "BACK", reply = "Gentle be good. He always cried at de sad songs, my Thal'trak." },
        { text = "Something else.", next = "BACK" },
      },
    },

    platoon = {
      lines = {
        { id = "pl_default", text = "We came to see what the Firegut were chanting about, and we came too close. They took us at night, all of us, and the others died fighting, which is the good death, and I didn't get one." },
      },
      choices = {
        { text = "How did you die?", next = "platoon_death" },
        { text = "Something else.", next = "BACK" },
      },
    },
    platoon_death = {
      lines = {
        { id = "pd_default", text = "Chained to this altar, and the beast brutalized me for an hour until my body stopped. Then he ripped my wedding nose-ring off my face and stuck it on his finger, and I never saw such savagery, not even from the Blackrock." },
      },
      choices = {
        { text = "He'll pay for every minute of it.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "Something else.", next = "BACK" },
      },
    },

    krom = {
      lines = {
        { id = "kr_default", text = "The leader of these Firegut, huge and cruel, and smarter than an ogre has any right to be. He hides in the caves of this rock, and he'll have guards, so don't go in alone." },
      },
      choices = {
        { text = "What do you want done with him?", next = "krom_fate" },
        { text = "Something else.", next = "BACK" },
      },
    },
    krom_fate = {
      lines = {
        { id = "kf_default", text = "Find Krom'Grul and kill him, and take my ring back to Thal'trak. That's all the vengeance I want, because I'm dead and I've no use for more." },
      },
      choices = {
        { text = "Then he dies, and slowly.", next = "BACK", reply = "I won't stop you, and I won't pretend I'd mind hearing him scream. Just bring the ring home first, because Thal'trak matters more than my anger.", fx = { align = { honor = -1 } } },
        { text = "He'll die quick and clean, like a warrior should.", next = "BACK", reply = "You'd give that brute a warrior's death? Fine, then, you have more honor than he ever showed me, and I suppose that counts for something.", fx = { align = { honor = 1 } } },
        { text = "Something else.", next = "BACK" },
      },
    },

    thaltrak = {
      lines = {
        { id = "th_default", text = "Find Thal'trak, my husband, at Kargath, and tell him we'll meet again, in another life. Tell him it was my last mission, and we were going to the Hinterlands to live with my mother and father, and that I'm sorry I made him wait." },
      },
      choices = {
        { text = "He'll want to know if you suffered.", next = "thaltrak_lie" },
        { text = "Something else.", next = "BACK" },
      },
    },
    thaltrak_lie = {
      lines = {
        { id = "tl_default", text = "Then you decide what to tell him, because I can't. If he asks, and you think the truth will break him, I won't haunt you for a kind lie." },
      },
      choices = {
        { text = "He deserves the truth, all of it.", next = "BACK", reply = "Then tell him all of it, and tell him I didn't beg. He'll grieve hard, but he'd never forgive a lie, and neither would I.", fx = { align = { order = 1 } } },
        { text = "I'll spare him the worst of it.", next = "BACK", reply = "Be kind to him, then, as I can't be anymore. He'll know you held something back, though, because he always knew when I did.", fx = { align = { order = -1 } } },
        { text = "Something else.", next = "BACK" },
      },
    },

    ritual = {
      lines = {
        { id = "ri_default", text = "Something old and ugly, with fire and chanting and blood on the altar, and they wanted a living sacrifice for the end of it. I never learned who taught them, because they killed me before the chanting was done." },
      },
      choices = { { text = "Something else.", next = "BACK" } },
    },

    xspirit = {
      big = true,
      lines = {
        { id = "xs_default", text = "There are many of us here, my platoon and others before us, and none of us can leave while the Firegut chant over the stones. Maybe when Krom'Grul is dead they'll stop, and we can go." },
      },
      choices = {
        { text = "I'll see you all freed. Vengeance can come after.", next = "BACK", reply = "You'd put us before your own blood-price? My platoon would have liked you, and I think I do too, for whatever a ghost's liking is worth.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Vengeance first. The dead can wait a little longer.", next = "BACK", reply = "Spoken like a true soldier, mon, and I can't fault it. We've waited this long under the drums, so a little more won't break us.", fx = { align = { light = -1 } } },
        { text = "Something else.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You be brave, and you be kind to a dead woman, and that be two things I not find often on this rock." },
    },
    grievance = {
      { id = "dp_gv", text = "You treat me like I be just another ghost, mon. I be a soldier of Kargath, and I want respect." },
    },
    background = { { id = "tp_ba", text = "I was a Darkspear scout of the Horde and a wife, and now I be a ghost on a rock in the Burning Steppes, waiting for the loa to come and fetch me." } },
    advice = { { id = "tp_ad", text = "Never get close enough to hear the chanting, because by then they've already seen you, and no voodoo of mine could hide me." } },
    _none = { { id = "tp_none", text = "I don't know dat one. De dead don't know near as much as folk think, mon." } },
    voljin = { { id = "tp_voljin", text = "Vol'jin be our chief, mon, and he be wise. Tell him a Darkspear scout died well, if you ever see him." } },
    darkspear = { { id = "tp_darkspear", text = "The Darkspear be my people and my husband's, mon, but my mother and father live in the Hinterlands now. We was going to live there with them, after." } },
    firegut = { { id = "tp_firegut", text = "The Firegut chained me to this altar for their ritual. Krom'Grul be the one who did it, mon, and I hope you make him pay." } },
    thrall = { { id = "tp_thrall", text = "The Warchief give the Darkspear a home, and my husband fight for him. I fight for him too, in my way." } },
  },
}
