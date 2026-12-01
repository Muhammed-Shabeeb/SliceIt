 HStack{
                    Text("Appetite Level")
                        .font(.title2)
                        .bold()
                    Spacer()
                }
                HStack{
                    Picker("Appetite Level", selection: $appetiteLevel) {
                        ForEach (AppetiteLevel.allCases) { item in
                            
                            Text(item.rawValue).tag(item)
                        }
                        
                    }.pickerStyle(.segmented)
                }