.class Lio/rong/imkit/fragment/ConversationFragment$25;
.super Ljava/lang/Object;
.source "ConversationFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationFragment;->onCustomServiceEvaluation(ZLjava/lang/String;ZZ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/fragment/ConversationFragment;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationFragment;)V
    .locals 0

    .line 1472
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$25;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 1475
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$25;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$3200(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/CSEvaluateDialog;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1476
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$25;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$3202(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imkit/widget/CSEvaluateDialog;

    :cond_0
    return-void
.end method
