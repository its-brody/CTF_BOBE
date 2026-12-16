# this is only used in my own discord events

tag 123fd4a4-c45b-419e-a6a0-a42d3df3352d add ranked
tag 6bb59a33-168e-4b81-ba7e-c7eaceebd779 add ranked
tag 5badc1db-a3b8-48ba-acf8-0a777d5ff442 add ranked
tag 95c1ebd4-85f2-4b43-8d37-97cc4c91e9cc add ranked
tag 2fafc209-8815-4a3d-923c-d61cbca6f5fd add ranked
tag 3375a63c-66de-40be-acc4-6a89d2bbf84e add ranked
tag aa076db0-fd6f-47a6-b520-5ea5cb68b68e add ranked
tag 437b241e-770a-432e-b5fe-d048c19e0dc3 add ranked
tag 31236e94-29e7-4598-8e52-40672ea7f6c4 add ranked
tag 10425ffe-209a-480d-9a29-1efbbd9c818b add ranked
tag 2f5f6d3c-5a4f-4f2b-be1b-3fea2c4d95b2 add ranked
tag 89a92c88-992f-4062-8ff3-c717840cefc6 add ranked
tag ce3653b2-61ea-44a4-8e9e-897e06d54a8a add ranked
tag 38c85138-6991-4b49-9ea4-43770183aa25 add ranked
tag 9473b2ff-e271-4ee0-af1f-2c3b35ec59b7 add ranked
tag 3ea615f3-c9f9-47a0-bb59-157cbfb77d68 add ranked
tag da347eeb-4480-4caf-b607-13882bd31b35 add ranked
tag ee4d793e-88b5-4103-a9d3-8c1777641d9b add ranked
tag c3d5e3de-7209-4f5a-a804-a71e93fcfbd9 add ranked
tag bc8a2194-0d5c-4a03-a544-ec02f19c4bce add ranked
tag a24d7fd6-5981-41d9-a43c-9701d4d5f1d9 add ranked
tag 5add128f-0985-47e1-be8e-e5473b3881bb add ranked
tag ee426f2d-f25b-4056-9913-128d3e0e75e6 add ranked
tag cbebaabf-e9a9-4e86-98a2-0ee0d06c9e99 add ranked
tag 15872456-425d-45fe-89cb-6588310c10be add ranked
tag bcdb98a2-feff-4830-bc22-6a3148f010f9 add ranked
tag 993cf701-2cb0-4555-993e-63680b05acaf add ranked
tag 1f981ca8-f810-4870-8ab9-01e979eede67 add ranked
tag 08577208-5c59-4519-8eda-a1707ea910a6 add ranked
tag c27d2779-f8f9-42b9-91bb-c2eb516f5806 add ranked
tag 35bbde1f-23ca-4998-8b3e-2920d86ae348 add ranked
tag 6ba300d8-52fd-47e8-be6b-6df5fb2c2684 add ranked
tag b6641d9e-1915-4899-8672-925b10e6db04 add ranked
tag a18ba608-6772-427a-a5ee-116e735ab33e add ranked
tag cbb982e7-6dad-4121-b9ff-a92736e7217c add ranked
tag 85243ac3-9f0a-40ab-a1c4-64b6a1a0a961 add ranked
tag 48979568-a096-4c39-922b-fa8494d7061b add ranked
tag e4043339-7003-48ad-93bc-cb77f206cf08 add ranked
tag 685a0316-2290-4d3f-8446-5f30898ea9de add ranked
tag 6416850c-27e7-4531-8951-38cfd44aa3f7 add ranked
tag e8ad98a9-a23f-4fcf-93b8-a7ca9c9cdc0e add ranked
tag e54a9fb9-c629-4d3b-afc0-187a17e9540b add ranked
tag 4f1e8645-29ca-4196-b6d8-a4b625a37946 add ranked
tag ca7fa28a-72b0-4d7f-9482-770c08a224fe add ranked



scoreboard players set $red bobe_ranks 0
scoreboard players set $blue bobe_ranks 0


# unranked add 2 to team rank
execute as @a[tag=!ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as @a[tag=!ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2


# rank 1
execute as bcdb98a2-feff-4830-bc22-6a3148f010f9 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 1
execute as 993cf701-2cb0-4555-993e-63680b05acaf if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 1
execute as 1f981ca8-f810-4870-8ab9-01e979eede67 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 1
execute as 08577208-5c59-4519-8eda-a1707ea910a6 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 1
execute as c27d2779-f8f9-42b9-91bb-c2eb516f5806 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 1
execute as 35bbde1f-23ca-4998-8b3e-2920d86ae348 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 1
execute as 6ba300d8-52fd-47e8-be6b-6df5fb2c2684 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 1
execute as cbb982e7-6dad-4121-b9ff-a92736e7217c if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 1
execute as 48979568-a096-4c39-922b-fa8494d7061b if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 1
execute as ca7fa28a-72b0-4d7f-9482-770c08a224fe if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 1


execute as bcdb98a2-feff-4830-bc22-6a3148f010f9 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 1
execute as 993cf701-2cb0-4555-993e-63680b05acaf if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 1
execute as 1f981ca8-f810-4870-8ab9-01e979eede67 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 1
execute as 08577208-5c59-4519-8eda-a1707ea910a6 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 1
execute as c27d2779-f8f9-42b9-91bb-c2eb516f5806 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 1
execute as 35bbde1f-23ca-4998-8b3e-2920d86ae348 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 1
execute as 6ba300d8-52fd-47e8-be6b-6df5fb2c2684 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 1
execute as cbb982e7-6dad-4121-b9ff-a92736e7217c if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 1
execute as 48979568-a096-4c39-922b-fa8494d7061b if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 1
execute as ca7fa28a-72b0-4d7f-9482-770c08a224fe if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 1


# rank 2
execute as 123fd4a4-c45b-419e-a6a0-a42d3df3352d if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 6bb59a33-168e-4b81-ba7e-c7eaceebd779 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 5badc1db-a3b8-48ba-acf8-0a777d5ff442 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 95c1ebd4-85f2-4b43-8d37-97cc4c91e9cc if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 2fafc209-8815-4a3d-923c-d61cbca6f5fd if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 3375a63c-66de-40be-acc4-6a89d2bbf84e if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as aa076db0-fd6f-47a6-b520-5ea5cb68b68e if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 437b241e-770a-432e-b5fe-d048c19e0dc3 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 31236e94-29e7-4598-8e52-40672ea7f6c4 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 2f5f6d3c-5a4f-4f2b-be1b-3fea2c4d95b2 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 89a92c88-992f-4062-8ff3-c717840cefc6 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as ce3653b2-61ea-44a4-8e9e-897e06d54a8a if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 38c85138-6991-4b49-9ea4-43770183aa25 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 9473b2ff-e271-4ee0-af1f-2c3b35ec59b7 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 3ea615f3-c9f9-47a0-bb59-157cbfb77d68 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as da347eeb-4480-4caf-b607-13882bd31b35 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as ee4d793e-88b5-4103-a9d3-8c1777641d9b if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as c3d5e3de-7209-4f5a-a804-a71e93fcfbd9 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as bc8a2194-0d5c-4a03-a544-ec02f19c4bce if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as a24d7fd6-5981-41d9-a43c-9701d4d5f1d9 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 5add128f-0985-47e1-be8e-e5473b3881bb if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as b6641d9e-1915-4899-8672-925b10e6db04 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as a18ba608-6772-427a-a5ee-116e735ab33e if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 85243ac3-9f0a-40ab-a1c4-64b6a1a0a961 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 685a0316-2290-4d3f-8446-5f30898ea9de if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 6416850c-27e7-4531-8951-38cfd44aa3f7 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as e54a9fb9-c629-4d3b-afc0-187a17e9540b if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2
execute as 4f1e8645-29ca-4196-b6d8-a4b625a37946 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 2


execute as 123fd4a4-c45b-419e-a6a0-a42d3df3352d if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 6bb59a33-168e-4b81-ba7e-c7eaceebd779 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 5badc1db-a3b8-48ba-acf8-0a777d5ff442 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 95c1ebd4-85f2-4b43-8d37-97cc4c91e9cc if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 2fafc209-8815-4a3d-923c-d61cbca6f5fd if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 3375a63c-66de-40be-acc4-6a89d2bbf84e if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as aa076db0-fd6f-47a6-b520-5ea5cb68b68e if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 437b241e-770a-432e-b5fe-d048c19e0dc3 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 31236e94-29e7-4598-8e52-40672ea7f6c4 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 2f5f6d3c-5a4f-4f2b-be1b-3fea2c4d95b2 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 89a92c88-992f-4062-8ff3-c717840cefc6 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as ce3653b2-61ea-44a4-8e9e-897e06d54a8a if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 38c85138-6991-4b49-9ea4-43770183aa25 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 9473b2ff-e271-4ee0-af1f-2c3b35ec59b7 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 3ea615f3-c9f9-47a0-bb59-157cbfb77d68 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
# ChaosRaptor (not his real
execute as da347eeb-4480-4caf-b607-13882bd31b35 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as ee4d793e-88b5-4103-a9d3-8c1777641d9b if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as c3d5e3de-7209-4f5a-a804-a71e93fcfbd9 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as bc8a2194-0d5c-4a03-a544-ec02f19c4bce if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as a24d7fd6-5981-41d9-a43c-9701d4d5f1d9 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 5add128f-0985-47e1-be8e-e5473b3881bb if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as b6641d9e-1915-4899-8672-925b10e6db04 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as a18ba608-6772-427a-a5ee-116e735ab33e if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 85243ac3-9f0a-40ab-a1c4-64b6a1a0a961 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 685a0316-2290-4d3f-8446-5f30898ea9de if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 6416850c-27e7-4531-8951-38cfd44aa3f7 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as e54a9fb9-c629-4d3b-afc0-187a17e9540b if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2
execute as 4f1e8645-29ca-4196-b6d8-a4b625a37946 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 2


# rank 3
execute as ee426f2d-f25b-4056-9913-128d3e0e75e6 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 3
execute as cbebaabf-e9a9-4e86-98a2-0ee0d06c9e99 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 3
execute as 15872456-425d-45fe-89cb-6588310c10be if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 3
execute as e4043339-7003-48ad-93bc-cb77f206cf08 if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 3
execute as 10425ffe-209a-480d-9a29-1efbbd9c818b if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 3
execute as e8ad98a9-a23f-4fcf-93b8-a7ca9c9cdc0e if entity @s[tag=ranked,team=Red] run scoreboard players add $red bobe_ranks 3

execute as ee426f2d-f25b-4056-9913-128d3e0e75e6 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 3
execute as cbebaabf-e9a9-4e86-98a2-0ee0d06c9e99 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 3
execute as 15872456-425d-45fe-89cb-6588310c10be if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 3
execute as e4043339-7003-48ad-93bc-cb77f206cf08 if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 3
execute as 10425ffe-209a-480d-9a29-1efbbd9c818b if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 3
execute as e8ad98a9-a23f-4fcf-93b8-a7ca9c9cdc0e if entity @s[tag=ranked,team=Blue] run scoreboard players add $blue bobe_ranks 3


tellraw @s ["","\n",{text:"Team Rankings",color:"#E0B767",type:"text"},"\n",{text:"R: ",color:"#D39C9C",type:"text"},{score:{name:"$red",objective:"bobe_ranks"},color:"red",type:"score"},"\n",{text:"B: ",color:"#8B8BDF",type:"text"},{score:{name:"$blue",objective:"bobe_ranks"},color:"blue",type:"score"},"\n","\n",{text:"Non-ranked Players (default rank=2): ",color:"gray",type:"text"},{selector:"@a[tag=!ranked,team=!]",type:"selector"}]

scoreboard players reset @a[scores={bobe_ranks=1..}] bobe_ranks