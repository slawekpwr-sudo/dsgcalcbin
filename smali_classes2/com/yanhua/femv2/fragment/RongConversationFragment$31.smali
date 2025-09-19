.class Lcom/yanhua/femv2/fragment/RongConversationFragment$31;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->csQuitEvaluate(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/lang/String;)V
    .locals 0

    .line 1380
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$31;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$31;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEvaluateCanceled()V
    .locals 2

    .line 1386
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$31;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$31;->val$msg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3900(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/lang/String;)V

    return-void
.end method

.method public onEvaluateSubmit()V
    .locals 2

    .line 1382
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$31;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$31;->val$msg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3900(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/lang/String;)V

    return-void
.end method
