.class Lcom/yanhua/femv2/activity/FAQActivity$2;
.super Ljava/lang/Object;
.source "FAQActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FAQActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/FAQActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FAQActivity;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FAQActivity$2;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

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

    .line 62
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FAQActivity$2;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/FAQActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    :try_start_0
    const-string p2, "question_key"

    .line 64
    iget-object p4, p0, Lcom/yanhua/femv2/activity/FAQActivity$2;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-static {p4}, Lcom/yanhua/femv2/activity/FAQActivity;->access$000(Lcom/yanhua/femv2/activity/FAQActivity;)Lorg/json/JSONArray;

    move-result-object p4

    invoke-virtual {p4, p3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p4

    const-string p5, "title"

    invoke-virtual {p4, p5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "url_key"

    .line 65
    iget-object p4, p0, Lcom/yanhua/femv2/activity/FAQActivity$2;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-static {p4}, Lcom/yanhua/femv2/activity/FAQActivity;->access$000(Lcom/yanhua/femv2/activity/FAQActivity;)Lorg/json/JSONArray;

    move-result-object p4

    invoke-virtual {p4, p3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p3

    const-string p4, "link"

    invoke-virtual {p3, p4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 66
    iget-object p2, p0, Lcom/yanhua/femv2/activity/FAQActivity$2;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    const/4 p3, -0x1

    invoke-virtual {p2, p3, p1}, Lcom/yanhua/femv2/activity/FAQActivity;->setResult(ILandroid/content/Intent;)V

    .line 67
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FAQActivity$2;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/FAQActivity;->finish()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 69
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
