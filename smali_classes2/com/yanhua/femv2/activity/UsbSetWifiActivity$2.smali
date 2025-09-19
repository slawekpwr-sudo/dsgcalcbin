.class Lcom/yanhua/femv2/activity/UsbSetWifiActivity$2;
.super Ljava/lang/Object;
.source "UsbSetWifiActivity.java"

# interfaces
.implements Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->showPopUpwindows()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$2;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionMenuClick(ILme/kareluo/ui/OptionMenu;)Z
    .locals 2

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    if-eq p1, p2, :cond_0

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 192
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$2;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const v1, 0x7f090141

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$2;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$100(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)[Ljava/lang/String;

    move-result-object v1

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return p2
.end method
