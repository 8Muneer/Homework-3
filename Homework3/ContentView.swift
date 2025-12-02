import SwiftUI

struct ContentView: View {
    
    @State private var name: String = "Muneer Esalih"
    @State private var email: String = "muneer.esalih@example.com"
    @State private var selectedRegion: Region = .europe
    @State private var enableNotifications: Bool = true
    @State private var darkMode: Bool = false
    
    var body: some View {
        ZStack {
            Color(.systemGray6)
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                
                Text("Account")
                    .font(.system(size: 34, weight: .bold))
                    .padding(.top, 24)
                
                VStack(alignment: .leading, spacing: 13) {
                    HStack(spacing: 16) {   
                        ZStack {
                            Circle()
                                .fill(Color(.blue.opacity(0.15)))
                                .frame(width: 60, height: 60)
                            
                            Image(systemName: "person.fill")
                                .font(.system(size: 26))
                                .foregroundColor(.blue)
                        }
                        
                        VStack(alignment: .leading) {
                            Text("Muneer Esalih")
                                .font(.headline)
                            Text(verbatim: "muneer.esalih@example.com")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                    }
                    
                    VStack(alignment: .leading) {
                        Text("Edit Profile")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        
                        TextField("Name", text: $name)
                            .textFieldStyle(.roundedBorder)
                        
                        TextField("Email", text: $email)
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(24)
                .shadow(color: Color.black.opacity(0.06), radius: 12, x: 0, y: 4)
                
                VStack(alignment: .leading) {
                    Text("Region")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    
                    Picker("Region", selection: $selectedRegion) {
                        ForEach(Region.allCases) { region in
                            Text(region.title).tag(region)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(24)
                .shadow(color: Color.black.opacity(0.06), radius: 12, x: 0, y: 4)
                
                VStack(alignment: .leading, spacing: 16) {
                    Text("Preferences")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    
                    Toggle(isOn: $enableNotifications) {
                        Text("Enable Notifications")
                            .font(.body)
                    }
                    
                    Toggle(isOn: $darkMode) {
                        Text("Dark Mode")
                            .font(.body)
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(24)
                .shadow(color: Color.black.opacity(0.06), radius: 12, x: 0, y: 4)
                
                Spacer()
                
                Button(action: {
                    print("Save Changes tapped")
                }) {
                    Text("Save Changes")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(16)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 24)
        }
    }
}


enum Region: String, CaseIterable, Identifiable {
    case europe
    case america
    case asia
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .europe: return "Europe"
        case .america: return "America"
        case .asia:    return "Asia"
        }
    }
}


#Preview {
    ContentView()
}
