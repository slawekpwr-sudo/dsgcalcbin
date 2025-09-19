.class public Lcom/yanhua/femv2/activity/tech/ConversationListForshopActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "ConversationListForshopActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/rongcloud/IRongCloudListener;


# instance fields
.field private fragment:Lio/rong/imkit/fragment/ConversationListFragment;

.field private uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method

.method private updateView()V
    .locals 3

    .line 39
    new-instance v0, Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-direct {v0}, Lio/rong/imkit/fragment/ConversationListFragment;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationListForshopActivity;->fragment:Lio/rong/imkit/fragment/ConversationListFragment;

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "rong://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ConversationListForshopActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "conversationlist"

    .line 41
    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 42
    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "false"

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 43
    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 44
    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->SYSTEM:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 45
    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 46
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationListForshopActivity;->uri:Landroid/net/Uri;

    .line 47
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationListForshopActivity;->fragment:Lio/rong/imkit/fragment/ConversationListFragment;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ConversationListForshopActivity;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lio/rong/imkit/fragment/ConversationListFragment;->setUri(Landroid/net/Uri;)V

    .line 48
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ConversationListForshopActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 49
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ConversationListForshopActivity;->fragment:Lio/rong/imkit/fragment/ConversationListFragment;

    const v2, 0x7f0903dd

    invoke-virtual {v0, v2, v1}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 50
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 55
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 33
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0166

    .line 34
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ConversationListForshopActivity;->setContentView(I)V

    .line 35
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ConversationListForshopActivity;->updateView()V

    return-void
.end method

.method public onError(ILjava/lang/String;Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onFail(ILjava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public onMessage(Lio/rong/imlib/model/Message;IZ)V
    .locals 0

    return-void
.end method

.method public onSuccess(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    const/4 p3, 0x1

    const/16 v0, 0x9

    if-ne p1, v0, :cond_0

    .line 61
    instance-of p1, p2, Ljava/util/ArrayList;

    if-eqz p1, :cond_1

    .line 62
    check-cast p2, Ljava/util/ArrayList;

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, p3, :cond_1

    .line 65
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    goto :goto_0

    :cond_0
    if-ne p1, p3, :cond_1

    .line 81
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p3, p2, p2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->dealWithUnreadMessage(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
