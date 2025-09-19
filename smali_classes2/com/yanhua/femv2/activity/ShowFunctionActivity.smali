.class public Lcom/yanhua/femv2/activity/ShowFunctionActivity;
.super Landroid/app/Activity;
.source "ShowFunctionActivity.java"


# static fields
.field private static final ACTIVITY_REQ_FILE_MANAGER:I = 0x64

.field public static final FUNCTION_BUSSNISS_KEY:Ljava/lang/String; = "function_bussniss_key"

.field public static final FUNCTION_ID_KEY:Ljava/lang/String; = "function_id_key"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private RelationPath:Ljava/lang/String;

.field private dir:Ljava/lang/String;

.field private isBussniss:Z

.field private isUserFile:Ljava/lang/String;

.field private menual:Lcom/yanhua/femv2/xml/mode/Menual;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    const-class v0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, ""

    .line 43
    iput-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->RelationPath:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->isUserFile:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)Lcom/yanhua/femv2/xml/mode/Menual;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->menual:Lcom/yanhua/femv2/xml/mode/Menual;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/ShowFunctionActivity;Lcom/yanhua/femv2/xml/mode/Menual;)Ljava/util/List;
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->getFunctionList(Lcom/yanhua/femv2/xml/mode/Menual;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)Z
    .locals 0

    .line 33
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->isBussniss:Z

    return p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)Ljava/lang/String;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->RelationPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)Ljava/lang/String;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->isUserFile:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500()Ljava/lang/String;
    .locals 1

    .line 33
    sget-object v0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/ShowFunctionActivity;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->showFileManager(Ljava/lang/String;)V

    return-void
.end method

.method private getFunctionList(Lcom/yanhua/femv2/xml/mode/Menual;)Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yanhua/femv2/xml/mode/Menual;",
            ")",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/other/FunctionItem;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    .line 199
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 201
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 202
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/support/MenuManager;->getRootMenu()Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object v2

    .line 203
    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "dir"

    invoke-static {v2, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    return-object v0

    .line 206
    :cond_1
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 207
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v2, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 208
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/support/MenuManager;->getFileList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 209
    :goto_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v3, v2, :cond_5

    .line 211
    :try_start_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 213
    check-cast v2, Lcom/yanhua/femv2/xml/mode/Menual;

    .line 214
    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "name"

    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 215
    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "ecu"

    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 216
    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "hdp"

    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 217
    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "img"

    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->getImgRelationPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 218
    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "class"

    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 219
    new-instance v4, Lcom/yanhua/femv2/model/other/FunctionItem;

    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getId()J

    move-result-wide v12

    move-object v6, v4

    invoke-direct/range {v6 .. v13}, Lcom/yanhua/femv2/model/other/FunctionItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 221
    iget-boolean v5, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->isBussniss:Z

    if-nez v5, :cond_3

    iget-boolean v5, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->isBussniss:Z

    if-nez v5, :cond_4

    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object v5

    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getId()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7, v0}, Lcom/yanhua/femv2/support/MenuManager;->isItemCanShow(JLjava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 222
    :cond_3
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 226
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    return-object v1

    :cond_6
    :goto_2
    return-object v0
.end method

.method private getImgRelationPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "CCDP_Web"

    aput-object v2, v0, v1

    .line 234
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    const-string v2, "Business/static"

    aput-object v2, v0, v1

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->dir:Ljava/lang/String;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const/4 v1, 0x4

    aput-object p1, v0, v1

    .line 233
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private showFileManager(Ljava/lang/String;)V
    .locals 4

    .line 189
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 190
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "is_hide_btm_input_layout"

    const/4 v3, 0x1

    .line 191
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v2, "type"

    const/4 v3, 0x0

    .line 192
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "def_file_path"

    .line 193
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    const/16 p1, 0x64

    .line 195
    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    const/16 v0, 0x64

    if-ne v0, p1, :cond_0

    const/4 v0, -0x1

    if-ne v0, p2, :cond_0

    if-eqz p3, :cond_0

    const-string v0, "ret_file_path"

    .line 173
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 174
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 175
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "FILESAVEPATH"

    .line 176
    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 177
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 181
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 185
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 47
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/support/LanguageChange;->setLanguage(Landroid/content/Context;Ljava/lang/String;)Z

    const p1, 0x7f0c0052

    .line 49
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->setContentView(I)V

    .line 50
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "function_bussniss_key"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->isBussniss:Z

    .line 51
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "function_id_key"

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    .line 52
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/support/MenuManager;->getMenu(J)Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->menual:Lcom/yanhua/femv2/xml/mode/Menual;

    .line 53
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "RelationPath"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->RelationPath:Ljava/lang/String;

    .line 54
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "isUserFile"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->isUserFile:Ljava/lang/String;

    .line 55
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->menual:Lcom/yanhua/femv2/xml/mode/Menual;

    if-nez p1, :cond_0

    .line 56
    sget-object p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->TAG:Ljava/lang/String;

    const-string v0, "\u83b7\u53d6\u83dc\u5355\u5931\u8d25"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->finish()V

    .line 61
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/MenuManager;->getRootMenu()Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "dir"

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->dir:Ljava/lang/String;

    .line 62
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->menual:Lcom/yanhua/femv2/xml/mode/Menual;

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "name"

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 64
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    const-string p1, ""

    :goto_0
    if-nez p1, :cond_1

    .line 67
    sget-object v0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->TAG:Ljava/lang/String;

    const-string v1, "\u83b7\u53d6\u6807\u9898\u5931\u8d25"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->finish()V

    :cond_1
    const v0, 0x7f090047

    .line 70
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;-><init>(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
