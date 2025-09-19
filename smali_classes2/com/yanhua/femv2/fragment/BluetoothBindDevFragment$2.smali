.class Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$2;
.super Ljava/lang/Object;
.source "BluetoothBindDevFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$2;->this$0:Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 135
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$2;->this$0:Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    .line 136
    instance-of p1, p1, Lcom/yanhua/femv2/activity/BluetoothActivity;

    return-void
.end method
