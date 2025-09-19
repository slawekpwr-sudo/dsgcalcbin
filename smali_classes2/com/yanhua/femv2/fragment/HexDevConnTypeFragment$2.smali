.class Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$2;
.super Ljava/lang/Object;
.source "HexDevConnTypeFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$2;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 102
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/model/hex/ConnTypeResult;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$2;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$000(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)I

    move-result v1

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lcom/yanhua/femv2/model/hex/ConnTypeResult;-><init>(ZI)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
