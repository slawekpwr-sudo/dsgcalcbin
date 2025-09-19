.class Lcom/yanhua/femv2/fragment/ToolFragment$3;
.super Ljava/lang/Object;
.source "ToolFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/ToolFragment;->initDataForView(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/ToolFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/ToolFragment;)V
    .locals 0

    .line 387
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 22

    move-object/from16 v1, p0

    const-string v0, "href"

    const-string v2, "a"

    const-string v3, "ToolFragment 408"

    .line 398
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$300()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v4

    const-string v5, "current_version_number"

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;I)I

    move-result v4

    .line 399
    sget-object v5, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->ACDP_II:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    invoke-virtual {v5}, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->getValue()I

    move-result v5

    if-ne v4, v5, :cond_0

    .line 400
    iget-object v4, v1, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    const-string v5, "ACDP-II"

    invoke-static {v4, v5}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$400(Lcom/yanhua/femv2/fragment/ToolFragment;Ljava/lang/String;)V

    const-string v4, "index-ACDP-II.html"

    .line 401
    sput-object v4, Lcom/yanhua/femv2/fragment/ToolFragment;->MAIN_PAGE:Ljava/lang/String;

    goto :goto_0

    .line 403
    :cond_0
    iget-object v4, v1, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    const-string v5, "Mini ACDP"

    invoke-static {v4, v5}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$400(Lcom/yanhua/femv2/fragment/ToolFragment;Ljava/lang/String;)V

    const-string v4, "index-bmw-fem.html"

    .line 404
    sput-object v4, Lcom/yanhua/femv2/fragment/ToolFragment;->MAIN_PAGE:Ljava/lang/String;

    .line 406
    :goto_0
    invoke-static {}, Lcom/yanhua/femv2/utils/Util;->isOnlineVersion()Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "UTF-8"

    const-string v6, "CCDP_Web"

    const/4 v7, 0x3

    const/4 v8, 0x1

    const/4 v9, 0x2

    const/4 v10, 0x0

    if-eqz v4, :cond_2

    :try_start_1
    new-array v4, v9, [Ljava/lang/String;

    .line 407
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v4, v10

    new-array v11, v9, [Ljava/lang/String;

    const-string v12, ".using"

    aput-object v12, v11, v10

    new-array v12, v7, [Ljava/lang/String;

    aput-object v6, v12, v10

    .line 408
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v8

    sget-object v13, Lcom/yanhua/femv2/fragment/ToolFragment;->MAIN_PAGE:Ljava/lang/String;

    aput-object v13, v12, v9

    invoke-static {v12}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v8

    .line 407
    invoke-static {v11}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v4, v8

    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 409
    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    new-array v4, v7, [Ljava/lang/String;

    .line 411
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getFullResBasePath()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v4, v10

    .line 412
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v4, v8

    sget-object v11, Lcom/yanhua/femv2/fragment/ToolFragment;->MAIN_PAGE:Ljava/lang/String;

    aput-object v11, v4, v9

    .line 411
    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 413
    new-instance v11, Ljava/net/URL;

    invoke-direct {v11, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 414
    invoke-virtual {v11}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v11

    check-cast v11, Ljava/net/HttpURLConnection;

    const-string v12, "GET"

    .line 415
    invoke-virtual {v11, v12}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 416
    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    invoke-virtual {v11, v12}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const-string v12, "Connection"

    const-string v13, "close"

    .line 417
    invoke-virtual {v11, v12, v13}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v12, 0x1f40

    .line 418
    invoke-virtual {v11, v12}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 420
    invoke-virtual {v11, v12}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 421
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v11

    invoke-static {v11, v5, v4}, Lorg/jsoup/Jsoup;->parse(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v5

    .line 422
    invoke-static {}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$000()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "377  remoteUrl "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v3, v4}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    new-array v4, v7, [Ljava/lang/String;

    .line 426
    invoke-static {v6}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v4, v10

    .line 427
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v4, v8

    sget-object v11, Lcom/yanhua/femv2/fragment/ToolFragment;->MAIN_PAGE:Ljava/lang/String;

    aput-object v11, v4, v9

    .line 426
    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 428
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v11, v5}, Lorg/jsoup/Jsoup;->parse(Ljava/io/File;Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v5

    .line 430
    invoke-static {}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$000()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "343 remoteUrl "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v3, v4}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    new-array v4, v7, [Ljava/lang/String;

    .line 434
    invoke-static {v6}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v4, v10

    .line 435
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v4, v8

    sget-object v11, Lcom/yanhua/femv2/fragment/ToolFragment;->MAIN_PAGE:Ljava/lang/String;

    aput-object v11, v4, v9

    .line 434
    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 436
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v11, v5}, Lorg/jsoup/Jsoup;->parse(Ljava/io/File;Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v5

    :goto_1
    const-string v4, "module-list-ul-li"

    .line 438
    invoke-virtual {v5, v4}, Lorg/jsoup/nodes/Document;->getElementsByClass(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v4

    .line 439
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 440
    invoke-virtual {v4}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jsoup/nodes/Element;

    const-string v12, "span"

    .line 441
    invoke-virtual {v11, v12}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v12

    invoke-virtual {v12}, Lorg/jsoup/select/Elements;->html()Ljava/lang/String;

    move-result-object v14

    .line 442
    invoke-virtual {v11, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v12

    invoke-virtual {v12, v0}, Lorg/jsoup/select/Elements;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "img"

    .line 443
    invoke-virtual {v11, v13}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v13

    const-string v15, "src"

    invoke-virtual {v13, v15}, Lorg/jsoup/select/Elements;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-array v15, v7, [Ljava/lang/String;

    aput-object v6, v15, v10

    .line 444
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    aput-object v16, v15, v8

    aput-object v13, v15, v9

    invoke-static {v15}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    new-array v13, v7, [Ljava/lang/String;

    aput-object v6, v13, v10

    .line 445
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    aput-object v16, v13, v8

    aput-object v12, v13, v9

    invoke-static {v13}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_3

    goto :goto_2

    .line 449
    :cond_3
    invoke-static {v12}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v13

    const-string v7, "key"

    invoke-virtual {v13, v7}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 451
    sget-object v13, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v12, v10, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    const-string v13, "yhstore"

    .line 452
    invoke-virtual {v7, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    .line 454
    invoke-virtual {v11, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v11

    invoke-virtual {v11, v0}, Lorg/jsoup/select/Elements;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_3

    :cond_4
    move-object v11, v12

    .line 456
    :goto_3
    new-instance v12, Lcom/yanhua/femv2/model/other/FunctionItem;

    const/16 v16, 0x0

    const-string v18, "image-text"

    const-wide/16 v19, 0x0

    move-object v13, v12

    move-object/from16 v21, v15

    move-object v15, v11

    move-object/from16 v17, v21

    invoke-direct/range {v13 .. v20}, Lcom/yanhua/femv2/model/other/FunctionItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 457
    invoke-virtual {v12, v7}, Lcom/yanhua/femv2/model/other/FunctionItem;->setKey(Ljava/lang/String;)V

    .line 458
    invoke-interface {v5, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 459
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v7

    move-object/from16 v11, v21

    invoke-virtual {v7, v11}, Lcom/yanhua/femv2/support/LocalResManager;->checkResSyn(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 460
    iget-object v0, v1, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/fragment/ToolFragment$3$1;

    invoke-direct {v2, v1}, Lcom/yanhua/femv2/fragment/ToolFragment$3$1;-><init>(Lcom/yanhua/femv2/fragment/ToolFragment$3;)V

    invoke-virtual {v0, v2}, Landroid/support/v4/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_5
    const/4 v7, 0x3

    goto/16 :goto_2

    .line 471
    :cond_6
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/yanhua/femv2/support/MenuManager;->setMainPageList(Ljava/util/List;)V

    .line 472
    iget-object v0, v1, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;

    invoke-direct {v2, v1, v5}, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;-><init>(Lcom/yanhua/femv2/fragment/ToolFragment$3;Ljava/util/List;)V

    invoke-virtual {v0, v2}, Landroid/support/v4/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    .line 496
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 497
    invoke-static {}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$000()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v3, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    iget-object v0, v1, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/fragment/ToolFragment$3$3;

    invoke-direct {v2, v1}, Lcom/yanhua/femv2/fragment/ToolFragment$3$3;-><init>(Lcom/yanhua/femv2/fragment/ToolFragment$3;)V

    invoke-virtual {v0, v2}, Landroid/support/v4/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 506
    :goto_4
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getNetWorkStatus()I

    move-result v0

    if-lez v0, :cond_7

    .line 507
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/yanhua/femv2/fragment/ToolFragment$3$4;

    invoke-direct {v2, v1}, Lcom/yanhua/femv2/fragment/ToolFragment$3$4;-><init>(Lcom/yanhua/femv2/fragment/ToolFragment$3;)V

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 513
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_7
    return-void
.end method
