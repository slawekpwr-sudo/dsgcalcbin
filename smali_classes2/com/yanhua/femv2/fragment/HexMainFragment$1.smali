.class Lcom/yanhua/femv2/fragment/HexMainFragment$1;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "HexMainFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HexMainFragment;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HexMainFragment;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Ljava/lang/Integer;)V
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$002(Lcom/yanhua/femv2/fragment/HexMainFragment;I)I

    .line 264
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$000(Lcom/yanhua/femv2/fragment/HexMainFragment;)I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$000(Lcom/yanhua/femv2/fragment/HexMainFragment;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->setFriendTipText(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 260
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment$1;->onSuccess(Ljava/lang/Integer;)V

    return-void
.end method
