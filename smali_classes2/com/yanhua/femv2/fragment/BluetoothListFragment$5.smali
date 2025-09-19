.class Lcom/yanhua/femv2/fragment/BluetoothListFragment$5;
.super Ljava/lang/Object;
.source "BluetoothListFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/BluetoothListFragment;->showTipDialog()V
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

    .line 287
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$5;->this$0:Lcom/yanhua/femv2/fragment/BluetoothListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 290
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$5;->this$0:Lcom/yanhua/femv2/fragment/BluetoothListFragment;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->tipDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->cancel()V

    .line 291
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$5;->this$0:Lcom/yanhua/femv2/fragment/BluetoothListFragment;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->tipDialog:Landroid/app/Dialog;

    return-void
.end method
