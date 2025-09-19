.class Lcom/yanhua/femv2/fragment/RongConversationFragment$43;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->onEventBackgroundThread(Lio/rong/imkit/model/Event$PlayAudioEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

.field final synthetic val$event:Lio/rong/imkit/model/Event$PlayAudioEvent;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imkit/model/Event$PlayAudioEvent;)V
    .locals 0

    .line 2266
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$43;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$43;->val$event:Lio/rong/imkit/model/Event$PlayAudioEvent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2268
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$43;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$43;->val$event:Lio/rong/imkit/model/Event$PlayAudioEvent;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$4000(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imkit/model/Event$PlayAudioEvent;)V

    return-void
.end method
