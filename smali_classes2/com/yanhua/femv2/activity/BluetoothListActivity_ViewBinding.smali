.class public Lcom/yanhua/femv2/activity/BluetoothListActivity_ViewBinding;
.super Ljava/lang/Object;
.source "BluetoothListActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/BluetoothListActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V
    .locals 1

    .line 22
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;Landroid/view/View;)V
    .locals 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    .line 29
    const-class v0, Landroid/widget/ListView;

    const v1, 0x7f090265

    const-string v2, "field \'mListLv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mListLv:Landroid/widget/ListView;

    .line 30
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09002f

    const-string v2, "field \'imageViewIndicator\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/BluetoothListActivity;->imageViewIndicator:Landroid/widget/ImageView;

    .line 31
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090210

    const-string v2, "field \'jumpTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/BluetoothListActivity;->jumpTv:Landroid/widget/TextView;

    .line 32
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f09007e

    const-string v2, "field \'bluetoothlist_help\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/BluetoothListActivity;->bluetoothlist_help:Landroid/widget/TextView;

    .line 33
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f09007f

    const-string v2, "field \'bluetoothlist_help_layout\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/BluetoothListActivity;->bluetoothlist_help_layout:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 39
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 41
    iput-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    .line 43
    iput-object v1, v0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mListLv:Landroid/widget/ListView;

    .line 44
    iput-object v1, v0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->imageViewIndicator:Landroid/widget/ImageView;

    .line 45
    iput-object v1, v0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->jumpTv:Landroid/widget/TextView;

    .line 46
    iput-object v1, v0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->bluetoothlist_help:Landroid/widget/TextView;

    .line 47
    iput-object v1, v0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->bluetoothlist_help_layout:Landroid/widget/LinearLayout;

    return-void

    .line 40
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
