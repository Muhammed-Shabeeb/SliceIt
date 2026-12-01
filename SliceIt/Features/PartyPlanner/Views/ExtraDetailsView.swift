VStack{
                   SectionHeaderView(sectionHeaderName: "Extra Details")
                    HStack{
                        Toggle(isOn: $isInsurance) {
                            Text("🎁 Add Leftover Insurance?")
                                .bold()
                            
                        }.tint(.orange)
                    }
                }