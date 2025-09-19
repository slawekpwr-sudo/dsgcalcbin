.class Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;
.super Ljava/lang/Object;
.source "DevSelectDlg.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const-string p1, "lic"

    const-string p2, "dev"

    const-string p4, "content"

    .line 78
    iget-object p5, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {p5}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)I

    move-result p5

    const-string v0, "name"

    if-gez p5, :cond_1

    .line 79
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {p1, p3}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$002(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;I)I

    .line 81
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {p2}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object p2

    invoke-virtual {p2, p3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    const-string p4, "item"

    invoke-virtual {p2, p4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$102(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    .line 82
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {p2}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object p2

    invoke-virtual {p2, p3}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/json/JSONObject;

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRelativePath:Ljava/lang/String;

    .line 83
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    .line 84
    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    iget-object p2, p2, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRelativePath:Ljava/lang/String;

    invoke-static {p2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 85
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRelativePath:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 86
    :cond_0
    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {p2, p1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$300(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_5

    :catch_0
    move-exception p1

    .line 88
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    goto/16 :goto_5

    :cond_1
    const/4 p5, 0x0

    .line 99
    :try_start_1
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1, p3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "node"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 100
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v2}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2, p3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_7

    :try_start_2
    const-string v2, "address"

    .line 101
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_6

    :try_start_3
    const-string v3, "ecu"

    .line 102
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, p4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_5

    :try_start_4
    const-string v4, "pub"

    .line 103
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, p4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_4

    :try_start_5
    const-string v4, "functionId"

    .line 104
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_3

    .line 105
    :try_start_6
    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 106
    iget-object v5, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v5}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v5, p3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_0

    :cond_2
    move-object p2, v4

    .line 109
    :goto_0
    :try_start_7
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 110
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1, p3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p3

    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_1

    move-object p5, p1

    goto :goto_4

    :cond_3
    move-object p5, v4

    goto :goto_4

    :catch_1
    move-exception p1

    goto :goto_3

    :catch_2
    move-exception p1

    move-object p2, p5

    goto :goto_3

    :catch_3
    move-exception p1

    move-object p2, p5

    move-object v4, p2

    goto :goto_3

    :catch_4
    move-exception p1

    move-object p2, p5

    move-object p4, p2

    move-object v4, p4

    goto :goto_3

    :catch_5
    move-exception p1

    move-object p2, p5

    move-object p4, p2

    move-object v3, p4

    goto :goto_2

    :catch_6
    move-exception p1

    move-object p2, p5

    move-object p4, p2

    move-object v2, p4

    goto :goto_1

    :catch_7
    move-exception p1

    move-object p2, p5

    move-object p4, p2

    move-object v0, p4

    move-object v2, v0

    :goto_1
    move-object v3, v2

    :goto_2
    move-object v4, v3

    .line 114
    :goto_3
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 117
    :goto_4
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    const/4 p3, 0x7

    new-array p3, p3, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v0, p3, v1

    const/4 v0, 0x1

    aput-object v2, p3, v0

    const/4 v0, 0x2

    aput-object v3, p3, v0

    const/4 v0, 0x3

    aput-object p4, p3, v0

    const/4 p4, 0x4

    aput-object v4, p3, p4

    const/4 p4, 0x5

    aput-object p2, p3, p4

    const/4 p2, 0x6

    aput-object p5, p3, p2

    invoke-virtual {p1, v1, p3}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->onBtnTap(I[Ljava/lang/String;)V

    :goto_5
    return-void
.end method
