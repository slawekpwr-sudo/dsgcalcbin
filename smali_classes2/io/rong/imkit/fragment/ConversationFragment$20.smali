.class Lio/rong/imkit/fragment/ConversationFragment$20;
.super Ljava/lang/Object;
.source "ConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationFragment;->csQuitEvaluate(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/fragment/ConversationFragment;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationFragment;Ljava/lang/String;)V
    .locals 0

    .line 1174
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$20;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment$20;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEvaluateCanceled()V
    .locals 2

    .line 1182
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$20;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$20;->val$msg:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$3300(Lio/rong/imkit/fragment/ConversationFragment;Ljava/lang/String;)V

    return-void
.end method

.method public onEvaluateSubmit()V
    .locals 2

    .line 1177
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$20;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$20;->val$msg:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$3300(Lio/rong/imkit/fragment/ConversationFragment;Ljava/lang/String;)V

    return-void
.end method
