.class Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;
.super Ljava/lang/Object;
.source "FriendListActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/FriendListActivity;->dialogForShare(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/FriendListActivity;

.field final synthetic val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

.field final synthetic val$nickName:Ljava/lang/String;

.field final synthetic val$userId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/FriendListActivity;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendListActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;->val$userId:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;->val$nickName:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    if-nez p4, :cond_0

    .line 218
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendListActivity;

    sget-object p3, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object p4, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;->val$userId:Ljava/lang/String;

    iget-object p5, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;->val$nickName:Ljava/lang/String;

    invoke-virtual {p1, p2, p3, p4, p5}, Lio/rong/imkit/RongIM;->startConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    .line 221
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendListActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->finish()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    if-ne p4, p1, :cond_1

    .line 224
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    .line 225
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendListActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->finish()V

    :cond_1
    :goto_0
    return-void
.end method
