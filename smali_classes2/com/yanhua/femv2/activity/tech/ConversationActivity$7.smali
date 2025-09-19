.class Lcom/yanhua/femv2/activity/tech/ConversationActivity$7;
.super Ljava/lang/Object;
.source "ConversationActivity.java"

# interfaces
.implements Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ConversationActivity;->onGroupEventTv(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

.field final synthetic val$close:Ljava/lang/String;

.field final synthetic val$contextItems:Ljava/util/List;

.field final synthetic val$invitation:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 365
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$7;->val$contextItems:Ljava/util/List;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$7;->val$invitation:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$7;->val$close:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionMenuClick(ILme/kareluo/ui/OptionMenu;)Z
    .locals 0

    .line 368
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$7;->val$contextItems:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lme/kareluo/ui/OptionMenu;

    invoke-virtual {p1}, Lme/kareluo/ui/OptionMenu;->getTitle()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 369
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$7;->val$invitation:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 370
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$400(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V

    goto :goto_1

    .line 371
    :cond_0
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$7;->val$close:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 373
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result p1

    if-nez p1, :cond_2

    .line 374
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$100()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result p2

    if-ne p1, p2, :cond_1

    goto :goto_0

    .line 377
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$600(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V

    goto :goto_1

    .line 375
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$500(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 379
    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    :cond_3
    :goto_1
    const/4 p1, 0x1

    return p1
.end method
