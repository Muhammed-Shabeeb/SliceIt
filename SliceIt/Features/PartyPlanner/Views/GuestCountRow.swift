 HStack{
                    //Guest Count label
                    HStack{
                        Text("🙍")
                            .font(.largeTitle)
                        Text("Adults")
                            .font(.title)
                    }
                    Spacer()
                    
                    //Customstepper
                    HStack{
                        
                        // '-' Button View
                        Button {
                            
                        } label: {
                            Image(systemName: "minus")
                               
                                .font(.title3)
                                .bold()
                        }.modifier(StepppertButtonModifier(buttonPosition: ButtonPosition.left))
                        
                        Text("\(count)")
                            .padding(8)
                            .font(.title)
                        
                        // '+' Button View
                        
                        Button {
                            
                        } label: {
                            Image(systemName: "plus")
                                .font(.title3)
                                .bold()
                        }.modifier(StepppertButtonModifier(buttonPosition: ButtonPosition.right))
                        
                    }
                }