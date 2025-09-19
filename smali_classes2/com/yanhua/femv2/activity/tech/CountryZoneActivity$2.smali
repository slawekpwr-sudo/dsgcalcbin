.class Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$2;
.super Ljava/lang/Object;
.source "CountryZoneActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 61
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 62
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->adapter:Lcom/yanhua/femv2/adapter/CountryZoneAdapter;

    invoke-virtual {p2, p3}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;

    const-string p3, "country_zone_ret_key"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 63
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    const/4 p3, -0x1

    invoke-virtual {p2, p3, p1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->setResult(ILandroid/content/Intent;)V

    .line 64
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->finish()V

    .line 65
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->hiddenSoftKeyBoard(Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method
