.class public Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "ConversationServiceListActivity.java"


# instance fields
.field private isSaleList:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method

.method private updateView()V
    .locals 4

    .line 34
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;->isSaleList:Z

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->newInstance(ZZ)Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    move-result-object v0

    .line 35
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rong://"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    const-string v2, "aaaaconversationlist"

    .line 36
    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 37
    invoke-virtual {v2}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "false"

    invoke-virtual {v1, v2, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 38
    invoke-virtual {v2}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 39
    invoke-virtual {v2}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->SYSTEM:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 40
    invoke-virtual {v2}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    .line 41
    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    .line 42
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->setUri(Landroid/net/Uri;)V

    .line 43
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v1

    const v2, 0x7f0900e2

    .line 44
    invoke-virtual {v1, v2, v0}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 45
    invoke-virtual {v1}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I

    return-void
.end method


# virtual methods
.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 21
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0029

    .line 22
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;->setContentView(I)V

    .line 23
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "arg_is_sale_key"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;->isSaleList:Z

    .line 24
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;->isSaleList:Z

    if-eqz p1, :cond_0

    const p1, 0x7f1000ee

    goto :goto_0

    :cond_0
    const p1, 0x7f1000ef

    :goto_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f090047

    .line 25
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 26
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;->updateView()V

    return-void
.end method
