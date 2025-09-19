.class public Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;
.super Landroid/app/Activity;
.source "GroupMemberListActivity.java"


# static fields
.field private static final ADD_MEMBER_REQ:I = 0x65

.field private static final MENU_ITEM_BANNED:I = 0x3

.field private static final MENU_ITEM_CONFINED:I = 0x5

.field private static final MENU_ITEM_CONTACT:I = 0x2

.field private static final MENU_ITEM_LIFT_BANNED:I = 0x4

.field private static final MENU_ITEM_LIFT_CONFINED:I = 0x6

.field private static final MENU_ITEM_PROFILE:I = 0x0

.field private static final MENU_ITEM_REMOVE:I = 0x7

.field private static final MENU_ITEM_SET_OWNER:I = 0x1


# instance fields
.field private adapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

.field private contextMenuItemTitles:[Ljava/lang/String;

.field private groupId:I

.field private listView:Landroid/widget/ExpandableListView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)Lcom/yanhua/femv2/adapter/FriendListAdapter;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->adapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;Landroid/view/View;Lcom/yanhua/femv2/model/tech/UserInfo;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->processUserTap(Landroid/view/View;Lcom/yanhua/femv2/model/tech/UserInfo;)V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)[Ljava/lang/String;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->contextMenuItemTitles:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;I)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->showUserInfo(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)I
    .locals 0

    .line 43
    iget p0, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->groupId:I

    return p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;III)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->setGroupOwner(III)V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;Lcom/yanhua/femv2/model/tech/UserInfo;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->startPrivateConversation(Lcom/yanhua/femv2/model/tech/UserInfo;)V

    return-void
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;Ljava/lang/String;III)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->processGroupMemberEvent(Ljava/lang/String;III)V

    return-void
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->loadData()V

    return-void
.end method

.method private loadData()V
    .locals 2

    .line 289
    iget v0, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->groupId:I

    new-instance v1, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$6;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$6;-><init>(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupMembers(ILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    return-void
.end method

.method private processGroupMemberEvent(Ljava/lang/String;III)V
    .locals 1

    .line 242
    new-instance v0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$4;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)V

    invoke-static {p1, p2, p3, p4, v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->groupMemberOperating(Ljava/lang/String;IIILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    return-void
.end method

.method private processUserTap(Landroid/view/View;Lcom/yanhua/femv2/model/tech/UserInfo;)V
    .locals 7

    .line 142
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 147
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 149
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result p1

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v0

    if-ne p1, v0, :cond_5

    .line 150
    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->showUserInfo(I)V

    goto/16 :goto_1

    .line 159
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    iget v2, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->groupId:I

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getGroupMemberLimitStatus(II)Lorg/json/JSONObject;

    move-result-object v1

    .line 161
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 162
    new-instance v3, Lme/kareluo/ui/OptionMenu;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->contextMenuItemTitles:[Ljava/lang/String;

    const/4 v5, 0x0

    aget-object v4, v4, v5

    invoke-direct {v3, v4}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isAdmin()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    .line 165
    new-instance v3, Lme/kareluo/ui/OptionMenu;

    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->contextMenuItemTitles:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-direct {v3, v5}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    :cond_1
    new-instance v3, Lme/kareluo/ui/OptionMenu;

    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->contextMenuItemTitles:[Ljava/lang/String;

    const/4 v6, 0x2

    aget-object v5, v5, v6

    invoke-direct {v3, v5}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v3, "banned"

    .line 168
    invoke-static {v1, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    const-string v5, "confinement"

    .line 169
    invoke-static {v1, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_2

    .line 172
    new-instance v1, Lme/kareluo/ui/OptionMenu;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->contextMenuItemTitles:[Ljava/lang/String;

    const/4 v5, 0x6

    aget-object v3, v3, v5

    invoke-direct {v1, v3}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 174
    :cond_2
    new-instance v1, Lme/kareluo/ui/OptionMenu;

    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->contextMenuItemTitles:[Ljava/lang/String;

    const/4 v6, 0x5

    aget-object v5, v5, v6

    invoke-direct {v1, v5}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-lez v3, :cond_3

    .line 177
    new-instance v1, Lme/kareluo/ui/OptionMenu;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->contextMenuItemTitles:[Ljava/lang/String;

    const/4 v5, 0x4

    aget-object v3, v3, v5

    invoke-direct {v1, v3}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 179
    :cond_3
    new-instance v1, Lme/kareluo/ui/OptionMenu;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->contextMenuItemTitles:[Ljava/lang/String;

    const/4 v5, 0x3

    aget-object v3, v3, v5

    invoke-direct {v1, v3}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    :goto_0
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isAdmin()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 184
    new-instance v1, Lme/kareluo/ui/OptionMenu;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->contextMenuItemTitles:[Ljava/lang/String;

    const/4 v5, 0x7

    aget-object v3, v3, v5

    invoke-direct {v1, v3}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    :cond_4
    new-instance v1, Lcom/yanhua/femv2/support/MyPopupMenuView;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/support/MyPopupMenuView;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x41a00000    # 20.0f

    .line 187
    invoke-virtual {v1, v3}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOptionMenuTextSize(F)V

    .line 188
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setMenuItems(Ljava/util/List;)V

    .line 189
    invoke-virtual {v1, v4}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOrientation(I)V

    const v2, 0x7f0902cb

    .line 190
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->show(Landroid/view/View;)V

    .line 191
    new-instance p1, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;

    invoke-direct {p1, p0, p2, v0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;Lcom/yanhua/femv2/model/tech/UserInfo;Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    invoke-virtual {v1, p1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOnMenuClickListener(Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;)V

    :cond_5
    :goto_1
    return-void
.end method

.method private setGroupOwner(III)V
    .locals 1

    .line 267
    new-instance v0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$5;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$5;-><init>(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)V

    invoke-static {p1, p2, p3, v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->setGroupOwner(IIILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    return-void
.end method

.method private showUserInfo(I)V
    .locals 2

    .line 283
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "user_id_key"

    .line 284
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 285
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private startPrivateConversation(Lcom/yanhua/femv2/model/tech/UserInfo;)V
    .locals 3

    .line 261
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 262
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 263
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getNickName()Ljava/lang/String;

    move-result-object p1

    .line 261
    invoke-virtual {v0, p0, v1, v2, p1}, Lio/rong/imkit/RongIM;->startConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    const/4 v0, -0x1

    if-ne v0, p2, :cond_0

    const/16 v0, 0x65

    if-ne v0, p1, :cond_0

    .line 115
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    const-string v1, "user_info_key"

    .line 116
    invoke-virtual {p3, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/tech/BasicInfo;

    .line 117
    iget v2, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->groupId:I

    .line 118
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/BasicInfo;->getUserId()I

    move-result v1

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    const-string v3, "AddGroupMember"

    .line 117
    invoke-direct {p0, v3, v2, v1, v0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->processGroupMemberEvent(Ljava/lang/String;III)V

    .line 120
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 138
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->finish()V

    return-void
.end method

.method public onClickRightImgView(Landroid/view/View;)V
    .locals 2

    .line 124
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 127
    :cond_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    .line 132
    :cond_1
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x0

    const-string v1, "next_step_key"

    .line 133
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/16 v0, 0x65

    .line 134
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 61
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 62
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f030006

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->contextMenuItemTitles:[Ljava/lang/String;

    const p1, 0x7f0c003b

    .line 63
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->setContentView(I)V

    const p1, 0x7f09005e

    .line 64
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    const v0, 0x7f0e0005

    .line 65
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x0

    .line 66
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    const v1, 0x7f090047

    .line 67
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f1001ae

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f09025a

    .line 68
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->listView:Landroid/widget/ExpandableListView;

    .line 69
    new-instance v1, Lcom/yanhua/femv2/adapter/FriendListAdapter;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-direct {v1, p0, v2, v3}, Lcom/yanhua/femv2/adapter/FriendListAdapter;-><init>(Landroid/content/Context;Ljava/util/Map;Ljava/util/Map;)V

    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->adapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    .line 71
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->listView:Landroid/widget/ExpandableListView;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->adapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 72
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->listView:Landroid/widget/ExpandableListView;

    new-instance v2, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 80
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->adapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->listView:Landroid/widget/ExpandableListView;

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->setListView(Landroid/widget/ExpandableListView;)V

    .line 82
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "group_id_key"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->groupId:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 87
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    .line 89
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    const p1, 0x7f090164

    .line 92
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/ui/SearchEditText;

    new-instance v0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)V

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/SearchEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 109
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->loadData()V

    return-void

    .line 84
    :catch_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->finish()V

    return-void
.end method
