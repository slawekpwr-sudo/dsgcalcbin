.class Lcom/yanhua/femv2/activity/FAQActivity$4;
.super Ljava/lang/Object;
.source "FAQActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/support/LocalResManager$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FAQActivity;->initView()V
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

    .line 92
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FAQActivity$4;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity$4;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const p1, 0x7f1003d3

    .line 116
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/activity/FAQActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 115
    :goto_0
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onProgress(I)V
    .locals 0

    return-void
.end method

.method public onResult()V
    .locals 4

    .line 95
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity$4;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v3, v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/FAQActivity;->access$102(Lcom/yanhua/femv2/activity/FAQActivity;I)I

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "CCDP_Web"

    .line 96
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    .line 97
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const-string v2, "FAQ/FAQ.txt"

    aput-object v2, v0, v1

    .line 96
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 98
    invoke-static {v0}, Lcom/yanhua/femv2/xml/FileUtil;->ExistFile(Ljava/lang/String;)Z

    move-result v1

    const v2, 0x7f1003d3

    if-eqz v1, :cond_1

    .line 100
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity$4;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    const-string v3, "cn"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    iput-object v3, v0, Lcom/yanhua/femv2/activity/FAQActivity;->cnArr:Lorg/json/JSONArray;

    .line 102
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity$4;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    const-string v3, "en"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    iput-object v1, v0, Lcom/yanhua/femv2/activity/FAQActivity;->enArr:Lorg/json/JSONArray;

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity$4;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/FAQActivity;->access$200(Lcom/yanhua/femv2/activity/FAQActivity;)Lcom/yanhua/femv2/adapter/FaqAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/FAQActivity$4;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/FAQActivity;->access$000(Lcom/yanhua/femv2/activity/FAQActivity;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/adapter/FaqAdapter;->setItemTitles(Lorg/json/JSONArray;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 105
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity$4;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/FAQActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 109
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity$4;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/FAQActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
