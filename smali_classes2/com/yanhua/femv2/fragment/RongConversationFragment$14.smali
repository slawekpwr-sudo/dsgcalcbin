.class Lcom/yanhua/femv2/fragment/RongConversationFragment$14;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->setMoreActionState(Lio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V
    .locals 0

    .line 700
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$14;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedEnable(Z)V
    .locals 1

    .line 702
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$14;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/imkit/RongExtension;->setMoreActionEnable(Z)V

    return-void
.end method
