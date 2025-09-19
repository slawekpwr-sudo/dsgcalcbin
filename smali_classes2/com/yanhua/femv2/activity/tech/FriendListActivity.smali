.class public Lcom/yanhua/femv2/activity/tech/FriendListActivity;
.super Landroid/app/Activity;
.source "FriendListActivity.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnChildClickListener;


# instance fields
.field action:Ljava/lang/String;

.field attachType:Ljava/lang/String;

.field content:Ljava/lang/String;

.field contentType:Ljava/lang/String;

.field goodsDesc:Ljava/lang/String;

.field goodsId:Ljava/lang/String;

.field goodsLink:Ljava/lang/String;

.field goodsPic:Ljava/lang/String;

.field goodsTitle:Ljava/lang/String;

.field link:Ljava/lang/String;

.field private mFriendListAdapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

.field private mFriendListView:Landroid/widget/ExpandableListView;

.field title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, ""

    .line 44
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->content:Ljava/lang/String;

    .line 45
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->link:Ljava/lang/String;

    .line 46
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->action:Ljava/lang/String;

    .line 47
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->contentType:Ljava/lang/String;

    .line 48
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->title:Ljava/lang/String;

    .line 49
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->attachType:Ljava/lang/String;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsId:Ljava/lang/String;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsTitle:Ljava/lang/String;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsDesc:Ljava/lang/String;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsLink:Ljava/lang/String;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsPic:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/FriendListActivity;)Lcom/yanhua/femv2/adapter/FriendListAdapter;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->mFriendListAdapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/FriendListActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->dialogForShare(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private dialogForShare(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 208
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    const-string v1, "\u63d0\u793a"

    .line 209
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 210
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    const-string v1, "\u5206\u4eab\u6210\u529f"

    .line 211
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    const-string v1, "\u7ee7\u7eed\u804a\u5929"

    const-string v2, "\u8fd4\u56de"

    .line 212
    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 213
    new-instance v1, Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;

    invoke-direct {v1, p0, p1, p2, v0}, Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/FriendListActivity;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    return-void
.end method

.method private loadData()V
    .locals 2

    .line 80
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 83
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 86
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/FriendListActivity$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/FriendListActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/FriendListActivity;)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getFriends(ILcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V

    return-void
.end method


# virtual methods
.method public onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 8

    .line 102
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->mFriendListAdapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    invoke-virtual {p1, p3, p4}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/UserInfo;

    .line 103
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    .line 104
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getNickName()Ljava/lang/String;

    move-result-object p1

    .line 122
    iget-object p3, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->contentType:Ljava/lang/String;

    const-string p4, "1"

    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 p5, 0x0

    if-eqz p3, :cond_0

    .line 127
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p4, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->title:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, "\n"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p6, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->content:Ljava/lang/String;

    invoke-virtual {p3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->link:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 128
    invoke-static {p3}, Lio/rong/message/TextMessage;->obtain(Ljava/lang/String;)Lio/rong/message/TextMessage;

    move-result-object p3

    .line 129
    sget-object p4, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p2, p4, p3}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p3

    .line 136
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p4

    new-instance p6, Lcom/yanhua/femv2/activity/tech/FriendListActivity$2;

    invoke-direct {p6, p0, p2, p1}, Lcom/yanhua/femv2/activity/tech/FriendListActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/FriendListActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "\u65f6\u95f4\u81ea\u5b9a\u4e49\u6d88\u606f1111"

    invoke-virtual {p4, p3, p1, p5, p6}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    goto :goto_0

    .line 162
    :cond_0
    iget-object p3, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->contentType:Ljava/lang/String;

    const-string p6, "11"

    invoke-virtual {p6, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 168
    new-instance p3, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsTitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsPic:Ljava/lang/String;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsId:Ljava/lang/String;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsLink:Ljava/lang/String;

    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsDesc:Ljava/lang/String;

    const-string v7, "1"

    move-object v0, p3

    move-object v6, p2

    invoke-direct/range {v0 .. v7}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    invoke-virtual {p3, p4}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsgsendstatus(Ljava/lang/String;)V

    .line 170
    sget-object p4, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p2, p4, p3}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p3

    .line 173
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p4

    new-instance p6, Lcom/yanhua/femv2/activity/tech/FriendListActivity$3;

    invoke-direct {p6, p0, p2, p1}, Lcom/yanhua/femv2/activity/tech/FriendListActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/FriendListActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "\u81ea\u5b9a\u4e49\u6d88\u606f"

    invoke-virtual {p4, p3, p1, p5, p6}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 52
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0035

    .line 53
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->setContentView(I)V

    .line 54
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "content"

    .line 56
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->content:Ljava/lang/String;

    const-string v0, "link"

    .line 57
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->link:Ljava/lang/String;

    const-string v0, "action"

    .line 58
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->action:Ljava/lang/String;

    const-string v0, "contentType"

    .line 59
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->contentType:Ljava/lang/String;

    const-string v0, "title"

    .line 60
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->title:Ljava/lang/String;

    const-string v0, "attachType"

    .line 62
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->attachType:Ljava/lang/String;

    const-string v0, "goodsId"

    .line 63
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsId:Ljava/lang/String;

    const-string v0, "goodsTitle"

    .line 64
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsTitle:Ljava/lang/String;

    const-string v0, "goodsDesc"

    .line 65
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsDesc:Ljava/lang/String;

    const-string v0, "goodsLink"

    .line 66
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsLink:Ljava/lang/String;

    const-string v0, "goodsPic"

    .line 67
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->goodsPic:Ljava/lang/String;

    :cond_0
    const p1, 0x7f09003e

    .line 70
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ExpandableListView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->mFriendListView:Landroid/widget/ExpandableListView;

    .line 71
    new-instance p1, Lcom/yanhua/femv2/adapter/FriendListAdapter;

    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    invoke-direct {p1, p0, v0, v1}, Lcom/yanhua/femv2/adapter/FriendListAdapter;-><init>(Landroid/content/Context;Ljava/util/Map;Ljava/util/Map;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->mFriendListAdapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    .line 73
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->mFriendListAdapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->mFriendListView:Landroid/widget/ExpandableListView;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->setListView(Landroid/widget/ExpandableListView;)V

    .line 74
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->mFriendListView:Landroid/widget/ExpandableListView;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->mFriendListAdapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 75
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->mFriendListView:Landroid/widget/ExpandableListView;

    invoke-virtual {p1, p0}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 76
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->loadData()V

    return-void
.end method
