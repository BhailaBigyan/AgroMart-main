import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: posRoot
    color: "#F0F4F0"

    property string userRole: "salesman"
    property string loggedInUser: "Admin"
    property string activeTab: userRole === "salesman" ? "Products" : "Store"
    property double totalAmount: 0
    property string searchQuery: ""
    property string categoryFilter: "All"

    // ── Edit overlay state ────────────────────────────────────────────────────
    property int    editIndex: -1
    property bool   editVisible: false

    // ── Cart helpers ──────────────────────────────────────────────────────────
    function addToCart(itemName, price) {
        for (var i = 0; i < cartModel.count; i++) {
            if (cartModel.get(i).name === itemName) {
                cartModel.setProperty(i, "qty", cartModel.get(i).qty + 1)
                calcTotal(); cartFeedback.flash(); return
            }
        }
        cartModel.append({ "name": itemName, "price": price, "qty": 1 })
        calcTotal(); cartFeedback.flash()
    }
    function removeFromCart(i)  { cartModel.remove(i); calcTotal() }
    function incrementCart(i)   { cartModel.setProperty(i,"qty",cartModel.get(i).qty+1); calcTotal() }
    function decrementCart(i)   {
        if (cartModel.get(i).qty <= 1) removeFromCart(i)
        else { cartModel.setProperty(i,"qty",cartModel.get(i).qty-1); calcTotal() }
    }
    function calcTotal() {
        var s=0; for(var j=0;j<cartModel.count;j++) s+=cartModel.get(j).price*cartModel.get(j).qty; totalAmount=s
    }
    function lowStockCount() {
        var n=0; var list=inventoryManager.vegetableList
        for(var i=0;i<list.length;i++) if(list[i].stock>0 && list[i].stock<5) n++
        return n
    }
    function categoryList() {
        var cats=["All"]; var list=inventoryManager.vegetableList
        for(var i=0;i<list.length;i++){
            var c=list[i].category||"General"
            if(cats.indexOf(c)<0) cats.push(c)
        }
        return cats
    }

    ListModel { id: cartModel }

    // ── Root layout ───────────────────────────────────────────────────────────
    RowLayout {
        anchors.fill: parent
        spacing: 0

        // ── SIDEBAR (Admin only) ──────────────────────────────────────────────
        Rectangle {
            Layout.preferredWidth: 220; Layout.fillHeight: true
            color: "#1A3D16"
            visible: userRole === "salesman"

            Canvas {
                anchors.fill: parent; opacity: 0.05
                onPaint: {
                    var ctx=getContext("2d"); ctx.strokeStyle="#FFF"; ctx.lineWidth=1
                    for(var y=0;y<height;y+=30){ctx.beginPath();ctx.moveTo(0,y);ctx.lineTo(width,y);ctx.stroke()}
                    for(var x=0;x<width;x+=30){ctx.beginPath();ctx.moveTo(x,0);ctx.lineTo(x,height);ctx.stroke()}
                }
            }

            ColumnLayout {
                anchors.fill: parent; anchors.margins: 16; spacing: 6

                Item { Layout.preferredHeight: 10 }
                Rectangle {
                    width:64;height:64;radius:32;color:"#2D6B26"
                    Layout.alignment: Qt.AlignHCenter
                    border.color:"#4CAF50";border.width:2
                    Text { anchors.centerIn:parent; text:"🌿"; font.pixelSize:28 }
                }
                Text { text:"AgroMart"; color:"#FFF"; font.pixelSize:15; font.bold:true; Layout.alignment:Qt.AlignHCenter }
                Text { text:"👤 "+loggedInUser; color:"#81C784"; font.pixelSize:11; Layout.alignment:Qt.AlignHCenter }

                Item { Layout.preferredHeight:8 }
                Text { text:"NAVIGATION"; color:"#66BB6A"; font.pixelSize:10; font.bold:true; leftPadding:4 }

                Repeater {
                    model:[
                        {label:"Products",icon:"📦"},{label:"Users",icon:"👥"},
                        {label:"Customers",icon:"📇"},{label:"Reports",icon:"📊"},
                        {label:"History",icon:"🕒"}
                    ]
                    delegate: Rectangle {
                        Layout.fillWidth:true; height:44; radius:8
                        color: activeTab===modelData.label ? "#4CAF50" : navHov.containsMouse ? "#2A5224":"transparent"
                        Behavior on color { ColorAnimation { duration:150 } }
                        RowLayout {
                            anchors.fill:parent; anchors.leftMargin:12; anchors.rightMargin:8; spacing:10
                            Text { text:modelData.icon; font.pixelSize:16 }
                            Text { text:modelData.label; color:activeTab===modelData.label?"white":"#C8E6C9"; font.pixelSize:13; font.bold:activeTab===modelData.label }
                            Item { Layout.fillWidth:true }
                            Rectangle { width:6;height:6;radius:3;color:"#81C784";visible:activeTab===modelData.label }
                        }
                        MouseArea { id:navHov; anchors.fill:parent; hoverEnabled:true; onClicked:activeTab=modelData.label }
                    }
                }

                Item { Layout.fillHeight:true }
                Rectangle { Layout.fillWidth:true; height:1; color:"#2D5A27"; opacity:0.6 }
                Item { Layout.preferredHeight:4 }
                Rectangle {
                    Layout.fillWidth:true; height:42; radius:8
                    color: logHov.containsMouse?"#C62828":"#B71C1C"
                    Behavior on color { ColorAnimation{duration:150} }
                    RowLayout { anchors.centerIn:parent; spacing:8
                        Text{text:"🚪";font.pixelSize:16} Text{text:"Logout";color:"white";font.pixelSize:13;font.bold:true}
                    }
                    MouseArea { id:logHov; anchors.fill:parent; hoverEnabled:true; onClicked:loader.pop() }
                }
                Item { Layout.preferredHeight:6 }
            }
        }

        // ── CONTENT AREA ──────────────────────────────────────────────────────
        StackLayout {
            currentIndex: userRole==="customer" ? 5
                          : ["Products","Users","Customers","Reports","History"].indexOf(activeTab)
            Layout.fillWidth:true; Layout.fillHeight:true

            // ── Tab 0: Products ───────────────────────────────────────────────
            ColumnLayout {
                spacing:0

                // Header
                Rectangle {
                    Layout.fillWidth:true; height:70; color:"white"; border.color:"#E0E0E0"
                    RowLayout {
                        anchors.fill:parent; anchors.leftMargin:24; anchors.rightMargin:24; spacing:12
                        ColumnLayout {
                            spacing:2
                            Text { text:"📦 Product Management"; font.pixelSize:20; font.bold:true; color:"#1A3D16" }
                            Text { text:inventoryManager.vegetableList.length+" products in inventory"; font.pixelSize:12; color:"#888" }
                        }
                        Item { Layout.fillWidth:true }
                        Rectangle {
                            width:200;height:36;radius:18;color:"#F5F5F5";border.color:prodSearch.activeFocus?"#4CAF50":"#DDD"
                            RowLayout { anchors.fill:parent;anchors.leftMargin:12;anchors.rightMargin:12;spacing:6
                                Text{text:"🔍";font.pixelSize:13;color:"#999"}
                                TextField { id:prodSearch; Layout.fillWidth:true; placeholderText:"Search products…"; background:null; font.pixelSize:13; onTextChanged:searchQuery=text }
                            }
                        }
                    }
                }

                // Low-stock alert banner
                Rectangle {
                    Layout.fillWidth:true; height:36
                    color:"#FFF8E1"; border.color:"#FFD54F"
                    visible: lowStockCount() > 0
                    RowLayout {
                        anchors.fill:parent; anchors.leftMargin:16; anchors.rightMargin:16; spacing:8
                        Text { text:"⚠"; font.pixelSize:15; color:"#F57F17" }
                        Text { text:"Low stock alert! "+lowStockCount()+" product(s) have fewer than 5 units remaining."; font.pixelSize:12; color:"#795548" }
                    }
                }

                // Add product bar
                Rectangle {
                    Layout.fillWidth:true; height:64; color:"#F9FBF9"; border.color:"#E8F5E9"
                    RowLayout {
                        anchors.fill:parent; anchors.leftMargin:24; anchors.rightMargin:24; spacing:8
                        Text{text:"Add:";font.pixelSize:13;color:"#555";font.bold:true}

                        Rectangle { height:40;width:150;radius:6;color:"white";border.color:newName.activeFocus?"#4CAF50":"#DDD"
                            TextField{id:newName;anchors.fill:parent;leftPadding:12;placeholderText:"Product name";background:null;font.pixelSize:13} }
                        Rectangle { height:40;width:90;radius:6;color:"white";border.color:newPrice.activeFocus?"#4CAF50":"#DDD"
                            TextField{id:newPrice;anchors.fill:parent;leftPadding:12;placeholderText:"Price (Rs.)";background:null;font.pixelSize:13;inputMethodHints:Qt.ImhFormattedNumbersOnly} }
                        Rectangle { height:40;width:70;radius:6;color:"white";border.color:newStock.activeFocus?"#4CAF50":"#DDD"
                            TextField{id:newStock;anchors.fill:parent;leftPadding:12;placeholderText:"Stock";background:null;font.pixelSize:13;inputMethodHints:Qt.ImhDigitsOnly} }
                        Rectangle { height:40;width:80;radius:6;color:"white";border.color:newUnit.activeFocus?"#4CAF50":"#DDD"
                            TextField{id:newUnit;anchors.fill:parent;leftPadding:12;placeholderText:"Unit";background:null;font.pixelSize:13} }
                        Rectangle { height:40;width:100;radius:6;color:"white";border.color:newCat.activeFocus?"#4CAF50":"#DDD"
                            TextField{id:newCat;anchors.fill:parent;leftPadding:12;placeholderText:"Category";background:null;font.pixelSize:13} }

                        Rectangle {
                            height:40;width:90;radius:6
                            color:addHov.containsMouse?"#388E3C":"#4CAF50"
                            Behavior on color{ColorAnimation{duration:120}}
                            Text{anchors.centerIn:parent;text:"＋ Add";color:"white";font.pixelSize:13;font.bold:true}
                            MouseArea { id:addHov;anchors.fill:parent;hoverEnabled:true
                                onClicked: {
                                    if(newName.text!==""){
                                        inventoryManager.addVegetable(newName.text,
                                            parseFloat(newPrice.text||"0"),parseInt(newStock.text||"0"),
                                            newUnit.text||"pcs",newCat.text||"General")
                                        newName.text="";newPrice.text="";newStock.text="";newUnit.text="";newCat.text=""
                                    }
                                }
                            }
                        }
                    }
                }

                // Product grid
                GridView {
                    Layout.fillWidth:true; Layout.fillHeight:true
                    leftMargin:20; topMargin:16; bottomMargin:16
                    model: inventoryManager.vegetableList
                    cellWidth:190; cellHeight:220; clip:true

                    delegate: Rectangle {
                        width:176; height:208; color:"white"; radius:12
                        border.color: modelData.stock===0?"#FFCDD2":"#E8F5E9"; border.width:1.5
                        visible: searchQuery===""||modelData.name.toLowerCase().indexOf(searchQuery.toLowerCase())>=0

                        // Stock badge
                        Rectangle {
                            anchors.top:parent.top;anchors.right:parent.right;anchors.topMargin:10;anchors.rightMargin:10
                            width:52;height:20;radius:10
                            color:modelData.stock===0?"#FFCDD2":modelData.stock<5?"#FFF9C4":"#E8F5E9"
                            Text {
                                anchors.centerIn:parent; font.pixelSize:9; font.bold:true
                                text:modelData.stock===0?"Out":modelData.stock+" left"
                                color:modelData.stock===0?"#C62828":modelData.stock<5?"#F57F17":"#2E7D32"
                            }
                        }
                        // Category chip
                        Rectangle {
                            anchors.top:parent.top;anchors.left:parent.left;anchors.topMargin:10;anchors.leftMargin:10
                            height:20; width:catLabel.implicitWidth+16; radius:10; color:"#E8F5E9"
                            Text { id:catLabel; anchors.centerIn:parent; text:modelData.category||"General"; font.pixelSize:9; color:"#2E7D32" }
                        }

                        ColumnLayout {
                            anchors.centerIn:parent; anchors.verticalCenterOffset:10; spacing:5; width:parent.width-24

                            Text { text:modelData.name; font.bold:true; font.pixelSize:14; color:"#1A3D16"; Layout.alignment:Qt.AlignHCenter; elide:Text.ElideRight; Layout.fillWidth:true; horizontalAlignment:Text.AlignHCenter }
                            Text { text:"Rs. "+modelData.price.toFixed(2)+" / "+(modelData.unit||"pcs"); color:"#2D6B26"; font.pixelSize:12; Layout.alignment:Qt.AlignHCenter }

                            // Stock spinner
                            RowLayout {
                                Layout.alignment:Qt.AlignHCenter; spacing:6
                                Rectangle { width:28;height:28;radius:14;color:sMin.containsMouse?"#E8F5E9":"#F5F5F5"
                                    Text{anchors.centerIn:parent;text:"−";font.pixelSize:16;color:"#2D5A27"}
                                    MouseArea{id:sMin;anchors.fill:parent;hoverEnabled:true;onClicked:if(modelData.stock>0)inventoryManager.updateStock(index,modelData.stock-1)} }
                                Text{text:modelData.stock;font.pixelSize:15;font.bold:true;color:"#333";width:30;horizontalAlignment:Text.AlignHCenter}
                                Rectangle { width:28;height:28;radius:14;color:sAdd.containsMouse?"#E8F5E9":"#F5F5F5"
                                    Text{anchors.centerIn:parent;text:"+";font.pixelSize:16;color:"#2D5A27"}
                                    MouseArea{id:sAdd;anchors.fill:parent;hoverEnabled:true;onClicked:inventoryManager.updateStock(index,modelData.stock+1)} }
                            }

                            // Action buttons
                            RowLayout { Layout.fillWidth:true; spacing:6
                                Rectangle { Layout.fillWidth:true;height:28;radius:6
                                    color:editHov.containsMouse?"#E3F2FD":"#F3F8FF"; border.color:"#90CAF9"
                                    Text{anchors.centerIn:parent;text:"✏ Edit";font.pixelSize:11;color:"#1565C0"}
                                    MouseArea{id:editHov;anchors.fill:parent;hoverEnabled:true;onClicked:{
                                        editIndex=index
                                        editNameF.text=modelData.name; editPriceF.text=modelData.price
                                        editStockF.text=modelData.stock; editUnitF.text=modelData.unit||"pcs"
                                        editCatF.text=modelData.category||"General"; editVisible=true
                                    }}
                                }
                                Rectangle { width:28;height:28;radius:6
                                    color:delHov.containsMouse?"#FFCDD2":"#FFF5F5"; border.color:"#EF9A9A"
                                    Text{anchors.centerIn:parent;text:"🗑";font.pixelSize:13}
                                    MouseArea{id:delHov;anchors.fill:parent;hoverEnabled:true;onClicked:inventoryManager.removeVegetable(index)}
                                }
                            }
                        }
                    }
                }
            }

            // ── Tab 1: Users (Login users / Staff) ────────────────────────────
            ColumnLayout {
                spacing:0
                Rectangle {
                    Layout.fillWidth:true;height:70;color:"white";border.color:"#E0E0E0"
                    RowLayout{anchors.fill:parent;anchors.leftMargin:24;anchors.rightMargin:24
                        Text{text:"👥 Staff & User Management";font.pixelSize:20;font.bold:true;color:"#1A3D16"}
                        Item{Layout.fillWidth:true}
                        Text{text:inventoryManager.userList.length+" system users";font.pixelSize:12;color:"#888"}
                    }
                }
                // Add user bar
                Rectangle {
                    Layout.fillWidth:true;height:64;color:"#F9FBF9";border.color:"#E8F5E9"
                    RowLayout{anchors.fill:parent;anchors.leftMargin:24;anchors.rightMargin:24;spacing:10
                        Text{text:"New User:";font.pixelSize:13;color:"#555";font.bold:true}
                        Rectangle{height:40;width:160;radius:6;color:"white";border.color:uNameF.activeFocus?"#4CAF50":"#DDD"
                            TextField{id:uNameF;anchors.fill:parent;leftPadding:12;placeholderText:"Username";background:null;font.pixelSize:13}}
                        Rectangle{height:40;width:140;radius:6;color:"white";border.color:uPassF.activeFocus?"#4CAF50":"#DDD"
                            TextField{id:uPassF;anchors.fill:parent;leftPadding:12;placeholderText:"Password";background:null;font.pixelSize:13;echoMode:TextInput.Password}}
                        // Role chooser
                        Rectangle {
                            height:40;width:110;radius:6;color:"white";border.color:"#DDD"
                            RowLayout{anchors.fill:parent;anchors.leftMargin:10;anchors.rightMargin:10;spacing:6}
                            ComboBox{id:roleBox;anchors.fill:parent;model:["Admin","Staff"];font.pixelSize:13;background:Rectangle{color:"transparent"}}
                        }
                        Rectangle{height:40;width:100;radius:6
                            color:crtHov.containsMouse?"#388E3C":"#4CAF50"
                            Behavior on color{ColorAnimation{duration:120}}
                            Text{anchors.centerIn:parent;text:"＋ Create";color:"white";font.pixelSize:13;font.bold:true}
                            MouseArea{id:crtHov;anchors.fill:parent;hoverEnabled:true;onClicked:{
                                if(uNameF.text!==""){inventoryManager.addUser(uNameF.text,uPassF.text,roleBox.currentText);uNameF.text="";uPassF.text=""}
                            }}
                        }
                    }
                }
                ListView {
                    Layout.fillWidth:true;Layout.fillHeight:true;model:inventoryManager.userList;clip:true;spacing:1
                    delegate: Rectangle {
                        width:ListView.view?ListView.view.width:300;height:68
                        color:index%2===0?"white":"#FAFAFA"
                        RowLayout{anchors.fill:parent;anchors.leftMargin:24;anchors.rightMargin:24;spacing:14
                            Rectangle{width:40;height:40;radius:20;color:["#E8F5E9","#E3F2FD","#FFF3E0","#FCE4EC"][index%4]
                                Text{anchors.centerIn:parent;text:modelData.username.charAt(0).toUpperCase();font.pixelSize:18;font.bold:true;color:["#2E7D32","#1565C0","#E65100","#880E4F"][index%4]}}
                            ColumnLayout{spacing:2
                                Text{text:modelData.username;font.bold:true;font.pixelSize:14;color:"#1A3D16"}
                                Text{text:"Role: "+modelData.role;font.pixelSize:11;color:"#888"}
                            }
                            Item{Layout.fillWidth:true}
                            Rectangle{height:30;width:90;radius:6;color:rPwdHov.containsMouse?"#FFF9C4":"#FFFDE7";border.color:"#F9A825"
                                Text{anchors.centerIn:parent;text:"🔑 Reset";font.pixelSize:11;color:"#F57F17";font.bold:true}
                                MouseArea{id:rPwdHov;anchors.fill:parent;hoverEnabled:true;onClicked:inventoryManager.resetUserPassword(index,"1234")}}
                            Rectangle{height:30;width:30;radius:6;color:uDelHov.containsMouse?"#FFCDD2":"#FFF5F5";border.color:"#EF9A9A"
                                Text{anchors.centerIn:parent;text:"🗑";font.pixelSize:13}
                                MouseArea{id:uDelHov;anchors.fill:parent;hoverEnabled:true;onClicked:inventoryManager.removeUser(index)}}
                        }
                        Rectangle{anchors.bottom:parent.bottom;anchors.left:parent.left;anchors.right:parent.right;height:1;color:"#F0F0F0"}
                    }
                    Text{anchors.centerIn:parent;visible:inventoryManager.userList.length===0;text:"No users yet. Add one above.";color:"#999";font.pixelSize:14}
                }
            }

            // ── Tab 2: Customers ──────────────────────────────────────────────
            ColumnLayout {
                spacing:0
                Rectangle{Layout.fillWidth:true;height:70;color:"white";border.color:"#E0E0E0"
                    RowLayout{anchors.fill:parent;anchors.leftMargin:24;anchors.rightMargin:24
                        Text{text:"📇 Customer Directory";font.pixelSize:20;font.bold:true;color:"#1A3D16"}
                        Item{Layout.fillWidth:true}
                        Text{text:inventoryManager.customerList.length+" customers";font.pixelSize:12;color:"#888"}
                    }}
                // Add customer bar
                Rectangle{Layout.fillWidth:true;height:64;color:"#F9FBF9";border.color:"#E8F5E9"
                    RowLayout{anchors.fill:parent;anchors.leftMargin:24;anchors.rightMargin:24;spacing:10
                        Text{text:"New Customer:";font.pixelSize:13;color:"#555";font.bold:true}
                        Rectangle{height:40;width:200;radius:6;color:"white";border.color:cNm.activeFocus?"#4CAF50":"#DDD"
                            TextField{id:cNm;anchors.fill:parent;leftPadding:12;placeholderText:"Full name";background:null;font.pixelSize:13}}
                        Rectangle{height:40;width:160;radius:6;color:"white";border.color:cPh.activeFocus?"#4CAF50":"#DDD"
                            TextField{id:cPh;anchors.fill:parent;leftPadding:12;placeholderText:"Phone / ID";background:null;font.pixelSize:13}}
                        Rectangle{height:40;width:110;radius:6;color:addCHov.containsMouse?"#388E3C":"#4CAF50"
                            Behavior on color{ColorAnimation{duration:120}}
                            Text{anchors.centerIn:parent;text:"＋ Add";color:"white";font.pixelSize:13;font.bold:true}
                            MouseArea{id:addCHov;anchors.fill:parent;hoverEnabled:true;onClicked:{
                                if(cNm.text!==""){inventoryManager.addCustomer(cNm.text,cPh.text);cNm.text="";cPh.text=""}}}}
                    }}
                ListView{Layout.fillWidth:true;Layout.fillHeight:true;model:inventoryManager.customerList;clip:true;spacing:1
                    delegate:Rectangle{width:ListView.view?ListView.view.width:300;height:68;color:index%2===0?"white":"#FAFAFA"
                        RowLayout{anchors.fill:parent;anchors.leftMargin:24;anchors.rightMargin:24;spacing:14
                            Rectangle{width:40;height:40;radius:20;color:["#E8F5E9","#E3F2FD","#FFF3E0","#FCE4EC"][index%4]
                                Text{anchors.centerIn:parent;text:modelData.name.charAt(0).toUpperCase();font.pixelSize:18;font.bold:true;color:["#2E7D32","#1565C0","#E65100","#880E4F"][index%4]}}
                            ColumnLayout{spacing:2
                                TextField{text:modelData.name;font.bold:true;font.pixelSize:14;background:null;color:"#1A3D16";onEditingFinished:inventoryManager.editCustomerName(index,text)}
                                Text{text:"📞 "+modelData.phone+"  •  ID: "+(index+1001);font.pixelSize:11;color:"#888"}}
                            Item{Layout.fillWidth:true}
                            Rectangle{height:30;width:110;radius:6;color:crstHov.containsMouse?"#FFF9C4":"#FFFDE7";border.color:"#F9A825"
                                Text{anchors.centerIn:parent;text:"🔑 Reset PIN";font.pixelSize:11;color:"#F57F17";font.bold:true}
                                MouseArea{id:crstHov;anchors.fill:parent;hoverEnabled:true;onClicked:inventoryManager.resetCustomerPassword(index,"1234")}}
                            Rectangle{height:30;width:30;radius:6;color:cDelHov.containsMouse?"#FFCDD2":"#FFF5F5";border.color:"#EF9A9A"
                                Text{anchors.centerIn:parent;text:"🗑";font.pixelSize:13}
                                MouseArea{id:cDelHov;anchors.fill:parent;hoverEnabled:true;onClicked:inventoryManager.removeCustomer(index)}}
                        }
                        Rectangle{anchors.bottom:parent.bottom;anchors.left:parent.left;anchors.right:parent.right;height:1;color:"#F0F0F0"}
                    }
                    Text{anchors.centerIn:parent;visible:inventoryManager.customerList.length===0;text:"No customers registered yet.";color:"#999";font.pixelSize:14}
                }
            }

            // ── Tab 3: Reports ────────────────────────────────────────────────
            ColumnLayout {
                spacing:0
                Rectangle{Layout.fillWidth:true;height:70;color:"white";border.color:"#E0E0E0"
                    RowLayout{anchors.fill:parent;anchors.leftMargin:24;anchors.rightMargin:24
                        Text{text:"📊 Business Analytics";font.pixelSize:20;font.bold:true;color:"#1A3D16"}
                        Item{Layout.fillWidth:true}
                        Text{text:Qt.formatDateTime(new Date(),"dd MMM yyyy");font.pixelSize:12;color:"#888"}
                    }}
                ScrollView{Layout.fillWidth:true;Layout.fillHeight:true;contentWidth:availableWidth
                    ColumnLayout{width:parent.width;spacing:24
                        Item{height:8}
                        RowLayout{Layout.fillWidth:true;Layout.leftMargin:24;Layout.rightMargin:24;spacing:16
                            Repeater{
                                model:[
                                    {label:"Total Revenue",value:"Rs. "+inventoryManager.totalRevenue.toFixed(2),icon:"💰",bg:"#1A3D16",accent:"#4CAF50"},
                                    {label:"Top Product",value:inventoryManager.getTopSellingProduct(),icon:"🏆",bg:"#1565C0",accent:"#42A5F5"},
                                    {label:"Total Orders",value:inventoryManager.salesHistory.length+"",icon:"🧾",bg:"#4E342E",accent:"#FF8A65"},
                                    {label:"In Stock Items",value:inventoryManager.vegetableList.length+"",icon:"📦",bg:"#4A148C",accent:"#CE93D8"}
                                ]
                                delegate:Rectangle{Layout.fillWidth:true;height:110;radius:14;color:modelData.bg
                                    Rectangle{width:48;height:48;radius:24;color:Qt.rgba(1,1,1,0.1);anchors.right:parent.right;anchors.top:parent.top;anchors.rightMargin:16;anchors.topMargin:16
                                        Text{anchors.centerIn:parent;text:modelData.icon;font.pixelSize:22}}
                                    ColumnLayout{anchors.left:parent.left;anchors.bottom:parent.bottom;anchors.leftMargin:18;anchors.bottomMargin:16;spacing:4
                                        Text{text:modelData.label;color:Qt.rgba(1,1,1,0.7);font.pixelSize:11;font.bold:true}
                                        Text{text:modelData.value;color:"white";font.pixelSize:22;font.bold:true}}
                                    Rectangle{anchors.bottom:parent.bottom;anchors.left:parent.left;anchors.right:parent.right;height:4;color:modelData.accent;radius:14}
                                }
                            }
                        }
                        Rectangle{Layout.fillWidth:true;Layout.leftMargin:24;Layout.rightMargin:24;height:240;radius:14;color:"white";border.color:"#E0E0E0"
                            ColumnLayout{anchors.fill:parent;anchors.margins:20;spacing:12
                                Text{text:"📋 Inventory Overview";font.pixelSize:15;font.bold:true;color:"#1A3D16"}
                                ListView{Layout.fillWidth:true;Layout.fillHeight:true;model:inventoryManager.vegetableList;clip:true
                                    delegate:RowLayout{width:ListView.view?ListView.view.width:300;height:36;spacing:12
                                        Text{text:modelData.name;font.pixelSize:13;color:"#333";Layout.fillWidth:true}
                                        Text{text:modelData.unit||"pcs";font.pixelSize:11;color:"#888";width:40}
                                        Text{text:"Rs. "+modelData.price;font.pixelSize:13;color:"#2D6B26";width:80;horizontalAlignment:Text.AlignRight}
                                        Rectangle{width:70;height:20;radius:10;color:modelData.stock===0?"#FFCDD2":modelData.stock<5?"#FFF9C4":"#E8F5E9"
                                            Text{anchors.centerIn:parent;font.pixelSize:10;font.bold:true;text:modelData.stock+" units";color:modelData.stock===0?"#C62828":modelData.stock<5?"#F57F17":"#2E7D32"}}
                                    }
                                }
                            }
                        }
                        Item{height:20}
                    }
                }
            }

            // ── Tab 4: History ────────────────────────────────────────────────
            ColumnLayout {
                spacing:0
                Rectangle{Layout.fillWidth:true;height:70;color:"white";border.color:"#E0E0E0"
                    RowLayout{anchors.fill:parent;anchors.leftMargin:24;anchors.rightMargin:24
                        Text{text:"🕒 Sales History";font.pixelSize:20;font.bold:true;color:"#1A3D16"}
                        Item{Layout.fillWidth:true}
                        Rectangle{height:36;width:130;radius:8;color:clrHov.containsMouse?"#FFCDD2":"#FFF5F5";border.color:"#EF9A9A"
                            Text{anchors.centerIn:parent;text:"🗑 Clear History";font.pixelSize:12;color:"#C62828";font.bold:true}
                            MouseArea{id:clrHov;anchors.fill:parent;hoverEnabled:true;onClicked:inventoryManager.clearHistory()}}
                    }}
                ListView{Layout.fillWidth:true;Layout.fillHeight:true;model:inventoryManager.salesHistory;clip:true;spacing:1
                    delegate:Rectangle{width:ListView.view?ListView.view.width:300;height:88;color:"white"
                        RowLayout{anchors.fill:parent;anchors.leftMargin:24;anchors.rightMargin:24;spacing:16
                            Rectangle{width:44;height:44;radius:8;color:"#E8F5E9";Text{anchors.centerIn:parent;text:"🧾";font.pixelSize:22}}
                            ColumnLayout{spacing:4
                                Text{text:modelData.date||"Unknown";font.bold:true;font.pixelSize:14;color:"#1A3D16"}
                                Text{text:modelData.items||"No details";color:"#666";font.pixelSize:12;elide:Text.ElideRight;width:300}}
                            Item{Layout.fillWidth:true}
                            Rectangle{height:34;width:110;radius:8;color:"#E8F5E9"
                                Text{anchors.centerIn:parent;text:"Rs. "+modelData.total.toFixed(2);font.bold:true;color:"#2E7D32";font.pixelSize:14}}
                        }
                        Rectangle{anchors.bottom:parent.bottom;anchors.left:parent.left;anchors.right:parent.right;height:1;color:"#F0F0F0"}
                    }
                    Text{anchors.centerIn:parent;visible:inventoryManager.salesHistory.length===0;text:"No sales recorded yet.\nSales will appear here after checkout.";horizontalAlignment:Text.AlignHCenter;color:"#999";font.pixelSize:14;lineHeight:1.6}
                }
            }

            // ── Tab 5: Staff Store ────────────────────────────────────────────
            RowLayout {
                spacing:0
                ColumnLayout {
                    Layout.fillWidth:true;Layout.fillHeight:true;spacing:0
                    // Header
                    Rectangle{Layout.fillWidth:true;height:70;color:"white";border.color:"#E0E0E0"
                        RowLayout{anchors.fill:parent;anchors.leftMargin:24;anchors.rightMargin:24
                            Text{text:"🛒 Shop";font.pixelSize:20;font.bold:true;color:"#1A3D16"}
                            Item{Layout.fillWidth:true}
                            Rectangle{width:200;height:36;radius:18;color:"#F5F5F5";border.color:custSrch.activeFocus?"#4CAF50":"#DDD"
                                RowLayout{anchors.fill:parent;anchors.leftMargin:12;anchors.rightMargin:12;spacing:6
                                    Text{text:"🔍";font.pixelSize:13;color:"#999"}
                                    TextField{id:custSrch;Layout.fillWidth:true;placeholderText:"Search…";background:null;font.pixelSize:13;onTextChanged:searchQuery=text}}}
                            Rectangle{height:36;width:90;radius:8;color:cLogHov.containsMouse?"#C62828":"#B71C1C"
                                Behavior on color{ColorAnimation{duration:120}}
                                Text{anchors.centerIn:parent;text:"Logout";color:"white";font.pixelSize:13;font.bold:true}
                                MouseArea{id:cLogHov;anchors.fill:parent;hoverEnabled:true;onClicked:loader.pop()}}
                        }}

                    // Category filter chips
                    Rectangle {
                        Layout.fillWidth:true; height:48; color:"#F9FBF9"; border.color:"#E8F5E9"
                        Row {
                            anchors.fill:parent; anchors.leftMargin:16; anchors.rightMargin:16; spacing:8
                            anchors.verticalCenter:parent.verticalCenter
                            Repeater {
                                model: categoryList()
                                delegate: Rectangle {
                                    height:32; width:chipTxt.implicitWidth+24; radius:16
                                    color:categoryFilter===modelData?"#4CAF50":"white"
                                    border.color:categoryFilter===modelData?"#4CAF50":"#DDD"
                                    Behavior on color{ColorAnimation{duration:120}}
                                    Text{id:chipTxt;anchors.centerIn:parent;text:modelData;font.pixelSize:12;font.bold:categoryFilter===modelData;color:categoryFilter===modelData?"white":"#555"}
                                    MouseArea{anchors.fill:parent;cursorShape:Qt.PointingHandCursor;onClicked:categoryFilter=modelData}
                                }
                            }
                        }
                    }

                    GridView {
                        Layout.fillWidth:true;Layout.fillHeight:true;leftMargin:20;topMargin:16;model:inventoryManager.vegetableList
                        cellWidth:170;cellHeight:210;clip:true
                        delegate:Rectangle{
                            width:154;height:196;color:"white";radius:12
                            border.color:modelData.stock===0?"#FFCDD2":"#E8F5E9";border.width:1.5
                            opacity:modelData.stock===0?0.6:1.0
                            visible:(searchQuery===""||modelData.name.toLowerCase().indexOf(searchQuery.toLowerCase())>=0)&&
                                    (categoryFilter==="All"||(modelData.category||"General")===categoryFilter)
                            ColumnLayout{anchors.centerIn:parent;spacing:6;width:parent.width-24
                                Rectangle{width:52;height:52;radius:26;color:modelData.stock===0?"#F5F5F5":"#E8F5E9";Layout.alignment:Qt.AlignHCenter
                                    Text{anchors.centerIn:parent;text:"🥦";font.pixelSize:26}}
                                Text{text:modelData.name;font.bold:true;font.pixelSize:13;color:"#1A3D16";Layout.alignment:Qt.AlignHCenter;elide:Text.ElideRight;Layout.fillWidth:true;horizontalAlignment:Text.AlignHCenter}
                                Text{text:"Rs. "+modelData.price.toFixed(2)+" / "+(modelData.unit||"pcs");color:"#2D6B26";font.pixelSize:12;Layout.alignment:Qt.AlignHCenter}
                                Text{text:modelData.stock===0?"Out of stock":modelData.stock+" available";font.pixelSize:10;color:modelData.stock===0?"#C62828":"#999";Layout.alignment:Qt.AlignHCenter}
                                Rectangle{Layout.fillWidth:true;height:32;radius:8
                                    color:modelData.stock===0?"#F5F5F5":(cBtnHov.containsMouse?"#388E3C":"#4CAF50")
                                    Behavior on color{ColorAnimation{duration:120}}
                                    Text{anchors.centerIn:parent;text:modelData.stock===0?"Unavailable":"+ Add to Cart";color:modelData.stock===0?"#AAA":"white";font.pixelSize:12;font.bold:true}
                                    MouseArea{id:cBtnHov;anchors.fill:parent;hoverEnabled:true;enabled:modelData.stock>0;onClicked:addToCart(modelData.name,modelData.price)}
                                }
                            }
                        }
                    }
                }

                // Cart sidebar
                Rectangle {
                    Layout.preferredWidth:300;Layout.fillHeight:true;color:"#FAFAFA";border.color:"#E0E0E0"
                    ColumnLayout{anchors.fill:parent;anchors.margins:16;spacing:12
                        RowLayout{
                            Text{text:"🧺 Basket";font.bold:true;font.pixelSize:18;color:"#1A3D16"}
                            Item{Layout.fillWidth:true}
                            Rectangle{id:cartFeedback;width:28;height:28;radius:14;color:"#E8F5E9"
                                Text{anchors.centerIn:parent;text:cartModel.count;font.pixelSize:13;font.bold:true;color:"#2E7D32"}
                                function flash(){flashAnim.start()}
                                SequentialAnimation on scale {
                                    id: flashAnim; running: false
                                    NumberAnimation { to: 1.3; duration: 100 }
                                    NumberAnimation { to: 1.0; duration: 100 }
                                }
                            }
                        }
                        Rectangle{Layout.fillWidth:true;height:1;color:"#E0E0E0"}
                        Item{Layout.fillWidth:true;Layout.fillHeight:true;visible:cartModel.count===0
                            ColumnLayout{anchors.centerIn:parent;spacing:8
                                Text{text:"🛒";font.pixelSize:40;Layout.alignment:Qt.AlignHCenter}
                                Text{text:"Your basket is empty";color:"#999";font.pixelSize:13;Layout.alignment:Qt.AlignHCenter}
                            }
                        }
                        ListView{Layout.fillWidth:true;Layout.fillHeight:true;model:cartModel;clip:true;spacing:6;visible:cartModel.count>0
                            delegate:Rectangle{width:ListView.view?ListView.view.width:260;height:64;radius:10;color:"white";border.color:"#EEE"
                                RowLayout{anchors.fill:parent;anchors.leftMargin:10;anchors.rightMargin:10;spacing:8
                                    ColumnLayout{spacing:2;Layout.fillWidth:true
                                        Text{text:model.name;font.bold:true;font.pixelSize:13;color:"#1A3D16";elide:Text.ElideRight;width:parent.width}
                                        Text{text:"Rs. "+(model.qty*model.price).toFixed(2);color:"#2D6B26";font.pixelSize:12}}
                                    RowLayout {
                                        spacing: 4
                                        Rectangle {
                                            width: 24; height: 24; radius: 12; color: "#F5F5F5"
                                            Text { anchors.centerIn: parent; text: "−"; font.pixelSize: 16; color: "#333" }
                                            MouseArea { anchors.fill: parent; onClicked: decrementCart(index) }
                                        }
                                        Text { text: model.qty; font.pixelSize: 14; font.bold: true; color: "#333"; width: 20; horizontalAlignment: Text.AlignHCenter }
                                        Rectangle {
                                            width: 24; height: 24; radius: 12; color: "#E8F5E9"
                                            Text { anchors.centerIn: parent; text: "+"; font.pixelSize: 16; color: "#2E7D32" }
                                            MouseArea { anchors.fill: parent; onClicked: incrementCart(index) }
                                        }
                                    }
                                }
                            }
                        }
                        Rectangle{Layout.fillWidth:true;height:48;radius:10;color:"#E8F5E9";visible:cartModel.count>0
                            RowLayout{anchors.fill:parent;anchors.leftMargin:14;anchors.rightMargin:14
                                Text{text:"Total";font.pixelSize:14;color:"#555"}
                                Item{Layout.fillWidth:true}
                                Text{text:"Rs. "+totalAmount.toFixed(2);font.pixelSize:18;font.bold:true;color:"#1A3D16"}
                            }
                        }
                        Rectangle{Layout.fillWidth:true;height:46;radius:10
                            color:cartModel.count>0?(chkHov.containsMouse?"#388E3C":"#4CAF50"):"#BDBDBD"
                            Behavior on color{ColorAnimation{duration:120}}
                            Text{anchors.centerIn:parent;text:cartModel.count>0?"✔ Confirm Order":"Add items to order";color:"white";font.pixelSize:14;font.bold:true}
                            MouseArea{id:chkHov;anchors.fill:parent;hoverEnabled:true;enabled:cartModel.count>0
                                onClicked:{
                                    var h=""
                                    for(var i=0;i<cartModel.count;i++){var it=cartModel.get(i);h+=it.qty+"x "+it.name+" ";inventoryManager.decrementStock(it.name,it.qty)}
                                    inventoryManager.processSale(h,totalAmount)
                                    cartModel.clear();totalAmount=0;statusPopup.open()
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    // ── Edit Product Overlay ──────────────────────────────────────────────────
    Rectangle {
        anchors.fill:parent; color:Qt.rgba(0,0,0,0.45); visible:editVisible
        MouseArea{anchors.fill:parent;onClicked:editVisible=false}
        Rectangle {
            anchors.centerIn:parent; width:420; height:360; radius:18; color:"white"
            MouseArea{anchors.fill:parent}
            ColumnLayout{anchors.fill:parent;anchors.margins:30;spacing:14
                Text{text:"✏ Edit Product";font.pixelSize:18;font.bold:true;color:"#1A3D16"}
                GridLayout{columns:2;columnSpacing:12;rowSpacing:10;Layout.fillWidth:true
                    Text{text:"Name";font.pixelSize:12;color:"#555"}
                    Rectangle{height:38;Layout.fillWidth:true;radius:8;color:"#F5F5F5";border.color:editNameF.activeFocus?"#4CAF50":"#DDD"
                        TextField{id:editNameF;anchors.fill:parent;leftPadding:12;background:null;font.pixelSize:13}}
                    Text{text:"Price (Rs.)";font.pixelSize:12;color:"#555"}
                    Rectangle{height:38;Layout.fillWidth:true;radius:8;color:"#F5F5F5";border.color:editPriceF.activeFocus?"#4CAF50":"#DDD"
                        TextField{id:editPriceF;anchors.fill:parent;leftPadding:12;background:null;font.pixelSize:13;inputMethodHints:Qt.ImhFormattedNumbersOnly}}
                    Text{text:"Stock";font.pixelSize:12;color:"#555"}
                    Rectangle{height:38;Layout.fillWidth:true;radius:8;color:"#F5F5F5";border.color:editStockF.activeFocus?"#4CAF50":"#DDD"
                        TextField{id:editStockF;anchors.fill:parent;leftPadding:12;background:null;font.pixelSize:13;inputMethodHints:Qt.ImhDigitsOnly}}
                    Text{text:"Unit";font.pixelSize:12;color:"#555"}
                    Rectangle{height:38;Layout.fillWidth:true;radius:8;color:"#F5F5F5";border.color:editUnitF.activeFocus?"#4CAF50":"#DDD"
                        TextField{id:editUnitF;anchors.fill:parent;leftPadding:12;background:null;font.pixelSize:13}}
                    Text{text:"Category";font.pixelSize:12;color:"#555"}
                    Rectangle{height:38;Layout.fillWidth:true;radius:8;color:"#F5F5F5";border.color:editCatF.activeFocus?"#4CAF50":"#DDD"
                        TextField{id:editCatF;anchors.fill:parent;leftPadding:12;background:null;font.pixelSize:13}}
                }
                RowLayout{Layout.fillWidth:true;spacing:12
                    Rectangle{Layout.fillWidth:true;height:42;radius:10;color:canHov.containsMouse?"#EEE":"#F5F5F5";border.color:"#DDD"
                        Text{anchors.centerIn:parent;text:"Cancel";font.pixelSize:13;color:"#555"}
                        MouseArea{id:canHov;anchors.fill:parent;hoverEnabled:true;onClicked:editVisible=false}}
                    Rectangle{Layout.fillWidth:true;height:42;radius:10;color:savHov.containsMouse?"#388E3C":"#4CAF50"
                        Behavior on color{ColorAnimation{duration:120}}
                        Text{anchors.centerIn:parent;text:"Save Changes";font.pixelSize:13;font.bold:true;color:"white"}
                        MouseArea{id:savHov;anchors.fill:parent;hoverEnabled:true;onClicked:{
                            inventoryManager.updateProduct(editIndex,editNameF.text,parseFloat(editPriceF.text||"0"),parseInt(editStockF.text||"0"),editUnitF.text,editCatF.text)
                            editVisible=false
                        }}
                    }
                }
            }
        }
    }

    // ── Success Popup ─────────────────────────────────────────────────────────
    Popup {
        id:statusPopup; width:300; height:150; anchors.centerIn:parent; modal:true
        enter:Transition{NumberAnimation{property:"opacity";from:0;to:1;duration:200}}
        exit:Transition{NumberAnimation{property:"opacity";from:1;to:0;duration:150}}
        background:Rectangle{radius:16;color:"white";border.color:"#4CAF50";border.width:2}
        ColumnLayout{anchors.centerIn:parent;spacing:10
            Text{text:"✅";font.pixelSize:36;Layout.alignment:Qt.AlignHCenter}
            Text{text:"Order Confirmed!";font.bold:true;font.pixelSize:17;color:"#1A3D16";Layout.alignment:Qt.AlignHCenter}
            Text{text:"Thank you for your purchase";font.pixelSize:12;color:"#666";Layout.alignment:Qt.AlignHCenter}
            Rectangle{Layout.alignment:Qt.AlignHCenter;height:36;width:100;radius:8;color:doneHov.containsMouse?"#388E3C":"#4CAF50"
                Behavior on color{ColorAnimation{duration:120}}
                Text{anchors.centerIn:parent;text:"Done";color:"white";font.pixelSize:13;font.bold:true}
                MouseArea{id:doneHov;anchors.fill:parent;hoverEnabled:true;onClicked:statusPopup.close()}}
        }
        Timer{interval:3000;running:statusPopup.visible;onTriggered:statusPopup.close()}
    }
}
