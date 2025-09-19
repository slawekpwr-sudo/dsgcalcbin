.class Lcom/yanhua/femv2/fragment/HexPinStateFragment$1;
.super Ljava/lang/Object;
.source "HexPinStateFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HexPinStateFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/HexPinStateFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HexPinStateFragment;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HexPinStateFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 134
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HexPinStateFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->access$002(Lcom/yanhua/femv2/fragment/HexPinStateFragment;Z)Z

    .line 135
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HexPinStateFragment;

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
