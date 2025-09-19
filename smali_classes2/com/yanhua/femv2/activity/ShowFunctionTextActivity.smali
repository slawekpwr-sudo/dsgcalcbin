.class public Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;
.super Landroid/app/ListActivity;
.source "ShowFunctionTextActivity.java"


# static fields
.field private static final ACTIVITY_REQ_FILE_MANAGER:I = 0x64

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private RelationPath:Ljava/lang/String;

.field private adapter:Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

.field functionLs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/other/FunctionItem;",
            ">;"
        }
    .end annotation
.end field

.field private isBussniss:Z

.field private isUserFile:Ljava/lang/String;

.field private menual:Lcom/yanhua/femv2/xml/mode/Menual;

.field title:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-class v0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Landroid/app/ListActivity;-><init>()V

    const-string v0, ""

    .line 39
    iput-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->RelationPath:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->isUserFile:Ljava/lang/String;

    .line 208
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->functionLs:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;)Ljava/lang/String;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->isUserFile:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;)Lcom/yanhua/femv2/xml/mode/Menual;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->menual:Lcom/yanhua/femv2/xml/mode/Menual;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;Lcom/yanhua/femv2/xml/mode/Menual;)Ljava/util/List;
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->getFunctionListforUserFile(Lcom/yanhua/femv2/xml/mode/Menual;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;Lcom/yanhua/femv2/xml/mode/Menual;)Ljava/util/List;
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->getFunctionList(Lcom/yanhua/femv2/xml/mode/Menual;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;)Lcom/yanhua/femv2/adapter/FunctionTextAdapter;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->adapter:Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

    return-object p0
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;Lcom/yanhua/femv2/adapter/FunctionTextAdapter;)Lcom/yanhua/femv2/adapter/FunctionTextAdapter;
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->adapter:Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

    return-object p1
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;)Ljava/lang/String;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->RelationPath:Ljava/lang/String;

    return-object p0
.end method

.method private checkmenu(Lcom/yanhua/femv2/xml/mode/Menual;Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 232
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "class"

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v0, "data"

    .line 233
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 234
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "ecu"

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 235
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "hdp"

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 236
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "name"

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v4, :cond_0

    .line 237
    invoke-virtual {v4, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    if-eqz v5, :cond_2

    invoke-virtual {v5, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 238
    :cond_1
    new-instance p2, Lcom/yanhua/femv2/model/other/FunctionItem;

    const/4 v6, 0x0

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getId()J

    move-result-wide v8

    move-object v2, p2

    invoke-direct/range {v2 .. v9}, Lcom/yanhua/femv2/model/other/FunctionItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 239
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->functionLs:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    return-void

    .line 243
    :cond_3
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    .line 245
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/xml/mode/Menual;

    .line 246
    invoke-direct {p0, v2, p2}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->checkmenu(Lcom/yanhua/femv2/xml/mode/Menual;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private getFunctionList(Lcom/yanhua/femv2/xml/mode/Menual;)Ljava/util/List;
    .locals 13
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

    if-eqz p1, :cond_3

    .line 183
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 185
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 186
    :goto_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 188
    :try_start_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 190
    check-cast v2, Lcom/yanhua/femv2/xml/mode/Menual;

    .line 191
    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "name"

    invoke-static {v3, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 192
    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "ecu"

    invoke-static {v3, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 193
    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "hdp"

    invoke-static {v3, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 194
    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "class"

    invoke-static {v3, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 195
    new-instance v3, Lcom/yanhua/femv2/model/other/FunctionItem;

    const/4 v9, 0x0

    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getId()J

    move-result-wide v11

    move-object v5, v3

    invoke-direct/range {v5 .. v12}, Lcom/yanhua/femv2/model/other/FunctionItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 196
    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "help"

    invoke-static {v2, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 197
    invoke-virtual {v3, v2}, Lcom/yanhua/femv2/model/other/FunctionItem;->setHelp(Ljava/lang/String;)V

    .line 198
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 201
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0

    :cond_3
    :goto_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private getFunctionListforUserFile(Lcom/yanhua/femv2/xml/mode/Menual;)Ljava/util/List;
    .locals 5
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

    if-eqz p1, :cond_3

    .line 210
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 213
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->functionLs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 214
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 215
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/MenuManager;->getDirTypeListMap()Ljava/util/Map;

    move-result-object v0

    .line 217
    :try_start_0
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 218
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 219
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "/0003"

    const-string v4, ""

    .line 220
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 221
    invoke-direct {p0, p1, v2}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->checkmenu(Lcom/yanhua/femv2/xml/mode/Menual;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 225
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 227
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->functionLs:Ljava/util/List;

    return-object p1

    :cond_3
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private showFileManager(Ljava/lang/String;)V
    .locals 4

    .line 173
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 174
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "is_hide_btm_input_layout"

    const/4 v3, 0x1

    .line 175
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v2, "type"

    const/4 v3, 0x0

    .line 176
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "def_file_path"

    .line 177
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    const/16 p1, 0x64

    .line 179
    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->startActivityForResult(Landroid/content/Intent;I)V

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

    .line 90
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 91
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 92
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "FILESAVEPATH"

    .line 93
    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 94
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 98
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/ListActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 102
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 43
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onCreate(Landroid/os/Bundle;)V

    .line 44
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/support/LanguageChange;->setLanguage(Landroid/content/Context;Ljava/lang/String;)Z

    const p1, 0x7f0c0053

    .line 45
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->setContentView(I)V

    .line 46
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "function_bussniss_key"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->isBussniss:Z

    .line 47
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "RelationPath"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->RelationPath:Ljava/lang/String;

    .line 48
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "isUserFile"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->isUserFile:Ljava/lang/String;

    .line 49
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "function_id_key"

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    .line 50
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/support/MenuManager;->getMenu(J)Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->menual:Lcom/yanhua/femv2/xml/mode/Menual;

    .line 51
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->menual:Lcom/yanhua/femv2/xml/mode/Menual;

    if-nez p1, :cond_0

    .line 52
    sget-object p1, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->TAG:Ljava/lang/String;

    const-string v0, "\u83b7\u53d6\u83dc\u5355\u5931\u8d25"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->finish()V

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "name"

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->title:Ljava/lang/String;

    .line 56
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->title:Ljava/lang/String;

    if-nez p1, :cond_1

    .line 57
    sget-object p1, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->TAG:Ljava/lang/String;

    const-string v0, "\u83b7\u53d6\u6807\u9898\u5931\u8d25"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->finish()V

    goto :goto_0

    :cond_1
    const p1, 0x7f090047

    .line 60
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->title:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;-><init>(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method protected onListItemClick(Landroid/widget/ListView;Landroid/view/View;IJ)V
    .locals 4

    .line 107
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->adapter:Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/other/FunctionItem;

    .line 108
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getType()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p3

    const p4, -0x58bfa1a1

    const/4 p5, 0x0

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p3, p4, :cond_2

    const p4, 0x2eefaa

    if-eq p3, p4, :cond_1

    const p4, 0x36452d

    if-eq p3, p4, :cond_0

    goto :goto_0

    :cond_0
    const-string p3, "text"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    const/4 p2, 0x1

    goto :goto_1

    :cond_1
    const-string p3, "data"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    const/4 p2, 0x2

    goto :goto_1

    :cond_2
    const-string p3, "image-text"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    const/4 p2, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p2, -0x1

    :goto_1
    const-string p3, "isUserFile"

    const-string p4, "RelationPath"

    const-string v2, "function_bussniss_key"

    const-string v3, "function_id_key"

    if-eqz p2, :cond_b

    if-eq p2, v1, :cond_a

    if-eq p2, v0, :cond_4

    goto/16 :goto_4

    .line 128
    :cond_4
    iget-boolean p2, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->isBussniss:Z

    const/4 p3, 0x3

    if-eqz p2, :cond_6

    .line 130
    sget-object p2, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p2, p4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object p2

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getId()J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/yanhua/femv2/support/MenuManager;->getRelationUrl(J)Ljava/lang/String;

    move-result-object p1

    .line 132
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 133
    invoke-static {p2, p1}, Lcom/yanhua/femv2/net/ServerConf;->getResFullUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 134
    invoke-static {}, Lcom/yanhua/femv2/utils/Util;->isOnlineVersion()Z

    move-result v2

    if-nez v2, :cond_5

    new-array p3, p3, [Ljava/lang/String;

    const-string p4, "CCDP_Web"

    .line 135
    invoke-static {p4}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    aput-object p4, p3, p5

    aput-object p2, p3, v1

    aput-object p1, p3, v0

    invoke-static {p3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 136
    :cond_5
    sget-object p1, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->TAG:Ljava/lang/String;

    invoke-static {p1, p4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "load_url_key"

    .line 139
    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 140
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_4

    .line 144
    :cond_6
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath2()Ljava/lang/String;

    move-result-object p2

    const-string p4, "0003"

    if-eqz p2, :cond_7

    new-array p2, p3, [Ljava/lang/String;

    .line 146
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p2, p5

    .line 147
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath2()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p2, v1

    aput-object p4, p2, v0

    .line 145
    invoke-static {v1, v1, p2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath(ZZ[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_7
    new-array p2, p3, [Ljava/lang/String;

    .line 150
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p2, p5

    .line 151
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p2, v1

    aput-object p4, p2, v0

    .line 149
    invoke-static {v1, v1, p2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath(ZZ[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 153
    :goto_2
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 155
    invoke-virtual {v2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-ge v2, v1, :cond_9

    .line 156
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath2()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_8

    new-array p2, p3, [Ljava/lang/String;

    .line 158
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object p3

    aput-object p3, p2, p5

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath2()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v1

    aput-object p4, p2, v0

    .line 157
    invoke-static {v1, v1, p2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath(ZZ[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_3

    .line 161
    :cond_8
    sget-object p1, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->TAG:Ljava/lang/String;

    const-string p2, "\u6587\u4ef6\u4e0d\u5b58\u5728"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 165
    :cond_9
    :goto_3
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->showFileManager(Ljava/lang/String;)V

    goto :goto_4

    .line 119
    :cond_a
    new-instance p2, Landroid/content/Intent;

    const-class p5, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    invoke-direct {p2, p0, p5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 121
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getId()J

    move-result-wide v0

    invoke-virtual {p2, v3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 122
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->isBussniss:Z

    invoke-virtual {p2, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 123
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->RelationPath:Ljava/lang/String;

    invoke-virtual {p2, p4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 124
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->isUserFile:Ljava/lang/String;

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 125
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_4

    .line 110
    :cond_b
    new-instance p2, Landroid/content/Intent;

    const-class p5, Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-direct {p2, p0, p5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 112
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getId()J

    move-result-wide v0

    invoke-virtual {p2, v3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 113
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->isBussniss:Z

    invoke-virtual {p2, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 114
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->RelationPath:Ljava/lang/String;

    invoke-virtual {p2, p4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 115
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->isUserFile:Ljava/lang/String;

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 116
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->startActivity(Landroid/content/Intent;)V

    :goto_4
    return-void
.end method
