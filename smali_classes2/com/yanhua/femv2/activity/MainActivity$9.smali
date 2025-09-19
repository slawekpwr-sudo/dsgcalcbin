.class Lcom/yanhua/femv2/activity/MainActivity$9;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/MainActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity;)V
    .locals 0

    .line 1350
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 9

    const-string p1, ""

    .line 1354
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onNotificationMessageArrived"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "ext"

    .line 1356
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 1357
    invoke-static {p2}, Lorg/apache/commons/lang3/StringEscapeUtils;->unescapeJava(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    .line 1360
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 1362
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    move-object v1, v0

    .line 1369
    :goto_0
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    const v2, 0x7f10018d

    invoke-virtual {p2, v2}, Lcom/yanhua/femv2/activity/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 1370
    iget-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    const v3, 0x7f100296

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/activity/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1371
    iget-object v4, p0, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v4, v4, Lcom/yanhua/femv2/activity/MainActivity;->user_info_red_point:Landroid/view/View;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    :try_start_1
    const-string v4, "title"

    .line 1373
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_5

    :try_start_2
    const-string v6, "type"

    .line 1374
    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_4

    :try_start_3
    const-string v7, "content"

    .line 1375
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_3

    .line 1376
    :try_start_4
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_2

    const-string v8, "new_function"

    .line 1377
    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 1378
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    const v5, 0x7f100297

    invoke-virtual {v3, v5}, Lcom/yanhua/femv2/activity/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_0
    const-string v8, "new_article"

    .line 1379
    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 1380
    iget-object v8, p0, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v8, v3}, Lcom/yanhua/femv2/activity/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1381
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/MainActivity;->learning_red_point:Landroid/view/View;

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_1
    const-string v3, "new_appVersion"

    .line 1382
    invoke-virtual {v6, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1384
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    const v5, 0x7f100054

    invoke-virtual {v3, v5}, Lcom/yanhua/femv2/activity/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    :cond_2
    :goto_1
    const-string v3, "url"

    .line 1387
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_2

    .line 1388
    :try_start_5
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/yanhua/femv2/activity/MainActivity;->access$1802(Lcom/yanhua/femv2/activity/MainActivity;Lcom/yanhua/femv2/sqlite/SqliteHelper;)Lcom/yanhua/femv2/sqlite/SqliteHelper;

    .line 1389
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    const-string v3, "pushmsg_title"

    .line 1390
    invoke-virtual {p1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "pushmsg_url"

    .line 1391
    invoke-virtual {p1, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "pushmsg_read"

    const-string v5, "0"

    .line 1392
    invoke-virtual {p1, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "pushmsg_type"

    .line 1393
    invoke-virtual {p1, v3, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "pushmsg_content"

    .line 1394
    invoke-virtual {p1, v3, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1395
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v3}, Lcom/yanhua/femv2/activity/MainActivity;->access$1800(Lcom/yanhua/femv2/activity/MainActivity;)Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v3

    const-string v5, "pushmsg"

    invoke-virtual {v3, v5, p1, v0, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertpushmsg(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception v0

    move-object v1, p1

    goto :goto_3

    :catch_3
    move-exception v0

    move-object v1, p1

    move-object v7, v1

    goto :goto_3

    :catch_4
    move-exception v0

    move-object v1, p1

    move-object v6, v1

    goto :goto_2

    :catch_5
    move-exception v0

    move-object v1, p1

    move-object v4, v1

    move-object v6, v4

    :goto_2
    move-object v7, v6

    .line 1397
    :goto_3
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 1400
    :goto_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/MainActivity;->access$300(Lcom/yanhua/femv2/activity/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1401
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-direct {p1, v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    .line 1402
    invoke-virtual {p1, v4}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 1403
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    .line 1404
    invoke-virtual {p1, v7}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 1405
    invoke-virtual {p1, v2, p2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 1407
    new-instance p2, Lcom/yanhua/femv2/activity/MainActivity$9$1;

    invoke-direct {p2, p0, v6, v1, p1}, Lcom/yanhua/femv2/activity/MainActivity$9$1;-><init>(Lcom/yanhua/femv2/activity/MainActivity$9;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    :cond_3
    return-void
.end method
