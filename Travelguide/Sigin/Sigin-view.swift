//
//  Sigin-view.swift
//  Travel Guide
//
//  Created by Nxtwave on 19/11/25.
//

import SwiftUI
import GoogleSignIn
import GoogleSignInSwift

struct Sigin_view: View {
    @StateObject var viewmodel = SigninViewModel()
    @State var isSignIn: Bool = false
    @State var showAlert : Bool = false
    @State var Name : String = ""
    @State var MobileNum : String = ""


    var body: some View {
        NavigationStack{
            ZStack{


                Image("Travelguide-bg")
                    .resizable()
                    .edgesIgnoringSafeArea(.all)



                .ignoresSafeArea()


                VStack{

                    Text("TravelFlow")
                        .font(.system(size: 40, weight: .semibold, design: .serif))
                        .foregroundColor(.white)

                    Text("Easy trips, Every time")
                        .font(.system(size: 20, weight: .semibold, design: .serif))
                        .foregroundColor(.white)
                        .italic()

                    GoogleSignInButton{
                        Task{
                            await viewmodel.signIn()
                            isSignIn = true
                        }
                    }
                    .padding(.horizontal)

                    if let errorMessage = viewmodel.errorMessage{
                        Text(errorMessage)
                    }

                    Text("Or")
                        .font(.system(size: 15, weight: .semibold, design: .default))
                        .foregroundColor(.white)


                    TextField("Name", text: $Name)
                        .padding(8)
                        .background()
                        .padding(.horizontal)

                    TextField("Mobile Number", text: $MobileNum)
                        .padding(8)
                        .background()
                        .padding(.horizontal)

                    Button {
                        if (Name != "") && (MobileNum != ""){
                            isSignIn = true
                        }else{
                            isSignIn = false
                            showAlert = true
                        }
                    } label: {
                        ButtonView(Buttontext: "Sigin", ButtonColor: .green.opacity(0.9))

                    }

                    .navigationDestination(isPresented: $isSignIn){
                        Home_view()
                            .navigationBarBackButtonHidden()
                    }

                    .alert(isPresented: $showAlert) {
                                Alert(
                                    title: Text("Empty Details"),
                                    message: Text("Please Enter Your Details!"),
                                    dismissButton: .default(Text("OK"))
                                )
                            }




                }
            }

        }
    }
}


struct ButtonView : View{
    let Buttontext: String
    let ButtonColor: Color
    var body : some View{

            Text(Buttontext)
                .frame(width:100)
                .padding()
                .background(ButtonColor)
                .cornerRadius(10)
                .shadow(radius: 10)
                .foregroundStyle(Color.white)


    }
}

#Preview {
    Sigin_view()
}
