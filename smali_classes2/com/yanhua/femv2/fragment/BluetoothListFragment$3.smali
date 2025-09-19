.class Lcom/yanhua/femv2/fragment/BluetoothListFragment$3;
.super Ljava/lang/Object;
.source "BluetoothListFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/BluetoothListFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/BluetoothListFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/BluetoothListFragment;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$3;->this$0:Lcom/yanhua/femv2/fragment/BluetoothListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 104
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$3;->this$0:Lcom/yanhua/femv2/fragment/BluetoothListFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    .line 105
    instance-of p1, p1, Lcom/yanhua/femv2/activity/BluetoothActivity;

    return-void
.end method
