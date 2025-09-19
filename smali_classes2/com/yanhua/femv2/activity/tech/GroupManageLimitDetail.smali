.class public Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;
.super Landroid/support/v7/app/AppCompatActivity;
.source "GroupManageLimitDetail.java"


# static fields
.field public static final ADMIN_ICO:Ljava/lang/String; = "admin_ico"

.field public static final ADMIN_ID:Ljava/lang/String; = "admin_id"

.field public static final ADMIN_NAME:Ljava/lang/String; = "admin_name"

.field public static final EVENT_STMT:Ljava/lang/String; = "event_stmt"

.field public static final REASON_STMT:Ljava/lang/String; = "reason_stmt"


# instance fields
.field private adminId:Ljava/lang/String;

.field private adminName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 58
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public contact(Landroid/view/View;)V
    .locals 3

    .line 46
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->adminId:Ljava/lang/String;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->adminName:Ljava/lang/String;

    invoke-virtual {p1, p0, v0, v1, v2}, Lio/rong/imkit/RongIM;->startConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public goBack(Landroid/view/View;)V
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->finish()V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 30
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c003a

    .line 31
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->setContentView(I)V

    .line 33
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "admin_id"

    const/4 v1, 0x0

    .line 34
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->adminId:Ljava/lang/String;

    const-string v0, "admin_name"

    .line 35
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->adminName:Ljava/lang/String;

    const-string v0, "%s(%s)"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 36
    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->adminName:Ljava/lang/String;

    aput-object v3, v2, v1

    const v3, 0x7f100049

    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const v2, 0x7f090492

    .line 37
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f090499

    .line 38
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v2, "event_stmt"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f09049a

    .line 39
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v2, "%s:"

    new-array v3, v4, [Ljava/lang/Object;

    const v4, 0x7f1001bd

    .line 40
    invoke-virtual {p0, v4}, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 39
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f09049b

    .line 41
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "reason_stmt"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 42
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
