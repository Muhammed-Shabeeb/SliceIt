VStack{
                    //adults Count
                    HStack{
                        GuestTitleView(guestImage: "😎",guestName: "3 Adults (Hungry)")
                            .foregroundStyle(.gray)
                        
                        Spacer()
                        
                        Text("18 Slices")
                    }
                    //kids Count
                    HStack{
                        GuestTitleView(guestImage: "🎈",guestName: "2 Kids (Hungry)")
                            .foregroundStyle(.gray)
                        
                        Spacer()
                        
                        Text("6 Slices")
                    }
                    //insurence
                    HStack{
                        GuestTitleView(guestImage: "🎁",guestName: "Leftover Insurance")
                            .foregroundStyle(.gray)
                        Spacer()
                        
                        Text("2 slice")
                    }
                }