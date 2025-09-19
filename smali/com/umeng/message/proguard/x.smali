.class public Lcom/umeng/message/proguard/x;
.super Ljava/lang/Object;
.source "UmengInAppMessageTracker.java"


# static fields
.field private static final a:Ljava/lang/String;

.field private static c:Z

.field private static d:Lcom/umeng/message/proguard/x;


# instance fields
.field private b:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    const-class v0, Lcom/umeng/message/proguard/x;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/x;->a:Ljava/lang/String;

    const/4 v0, 0x0

    .line 32
    sput-boolean v0, Lcom/umeng/message/proguard/x;->c:Z

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/message/proguard/x;->b:Landroid/content/Context;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/umeng/message/proguard/x;
    .locals 2

    .line 41
    sget-object v0, Lcom/umeng/message/proguard/x;->d:Lcom/umeng/message/proguard/x;

    if-nez v0, :cond_1

    .line 42
    const-class v0, Lcom/umeng/message/proguard/x;

    monitor-enter v0

    .line 43
    :try_start_0
    sget-object v1, Lcom/umeng/message/proguard/x;->d:Lcom/umeng/message/proguard/x;

    if-nez v1, :cond_0

    .line 44
    new-instance v1, Lcom/umeng/message/proguard/x;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/umeng/message/proguard/x;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/umeng/message/proguard/x;->d:Lcom/umeng/message/proguard/x;

    .line 46
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 48
    :cond_1
    :goto_0
    sget-object p0, Lcom/umeng/message/proguard/x;->d:Lcom/umeng/message/proguard/x;

    return-object p0
.end method

.method static synthetic a()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Lcom/umeng/message/proguard/x;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic a(Lcom/umeng/message/proguard/x;)Lorg/json/JSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Lcom/umeng/message/proguard/x;->b()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/umeng/message/proguard/x;Ljava/lang/String;IIIIIIII)Lorg/json/JSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    invoke-direct/range {p0 .. p9}, Lcom/umeng/message/proguard/x;->b(Ljava/lang/String;IIIIIIII)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Z)Z
    .locals 0

    .line 27
    sput-boolean p0, Lcom/umeng/message/proguard/x;->c:Z

    return p0
.end method

.method static synthetic b(Lcom/umeng/message/proguard/x;)Landroid/content/Context;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/umeng/message/proguard/x;->b:Landroid/content/Context;

    return-object p0
.end method

.method private b()Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 176
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 177
    invoke-static {}, Lcom/umeng/message/proguard/e;->a()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "header"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 178
    sget-boolean v1, Lcom/umeng/message/inapp/InAppMessageManager;->a:Z

    const-string v2, "pmode"

    if-eqz v1, :cond_0

    const-string v1, "0"

    .line 179
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    const-string v1, "1"

    .line 181
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_0
    return-object v0
.end method

.method private b(Ljava/lang/String;IIIIIIII)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 219
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 220
    invoke-static {}, Lcom/umeng/message/proguard/e;->a()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "header"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "msg_id"

    .line 221
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "msg_type"

    .line 222
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "num_display"

    .line 223
    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "num_open_full"

    .line 224
    invoke-virtual {v0, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "num_open_top"

    .line 225
    invoke-virtual {v0, p1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "num_open_bottom"

    .line 226
    invoke-virtual {v0, p1, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "num_close"

    .line 227
    invoke-virtual {v0, p1, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "num_duration"

    .line 228
    invoke-virtual {v0, p1, p8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "num_custom"

    .line 229
    invoke-virtual {v0, p1, p9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 231
    sget-object p1, Lcom/umeng/message/MsgConstant;->STATS_ENDPOINT:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/umeng/message/common/impl/JUTrack;->sendRequest(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method private c()V
    .locals 3

    .line 187
    sget-boolean v0, Lcom/umeng/message/proguard/x;->c:Z

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    .line 188
    sget-object v0, Lcom/umeng/message/proguard/x;->a:Ljava/lang/String;

    const-string v2, "sendInAppCacheLog\u5df2\u7ecf\u5728\u961f\u5217\u91cc\uff0c\u5ffd\u7565\u8be5\u8bf7\u6c42"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(Ljava/lang/String;I[Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 191
    sput-boolean v0, Lcom/umeng/message/proguard/x;->c:Z

    .line 192
    sget-object v0, Lcom/umeng/message/proguard/x;->a:Ljava/lang/String;

    const-string v2, "sendInAppCacheLog\u5f00\u59cb"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(Ljava/lang/String;I[Ljava/lang/String;)V

    .line 193
    new-instance v0, Lcom/umeng/message/proguard/x$4;

    invoke-direct {v0, p0}, Lcom/umeng/message/proguard/x$4;-><init>(Lcom/umeng/message/proguard/x;)V

    .line 213
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->b(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/umeng/message/inapp/IUmengInAppMessageCallback;)V
    .locals 1

    .line 55
    invoke-direct {p0}, Lcom/umeng/message/proguard/x;->c()V

    .line 56
    new-instance v0, Lcom/umeng/message/proguard/x$1;

    invoke-direct {v0, p0, p1}, Lcom/umeng/message/proguard/x$1;-><init>(Lcom/umeng/message/proguard/x;Lcom/umeng/message/inapp/IUmengInAppMessageCallback;)V

    .line 97
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/String;IIIIIIII)V
    .locals 12

    .line 154
    new-instance v11, Lcom/umeng/message/proguard/x$3;

    move-object v0, v11

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lcom/umeng/message/proguard/x$3;-><init>(Lcom/umeng/message/proguard/x;Ljava/lang/String;IIIIIIII)V

    .line 172
    invoke-static {v11}, Lcom/umeng/message/proguard/c;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method a(Ljava/lang/String;Lcom/umeng/message/inapp/IUmengInAppMessageCallback;)V
    .locals 1

    .line 104
    invoke-direct {p0}, Lcom/umeng/message/proguard/x;->c()V

    .line 105
    new-instance v0, Lcom/umeng/message/proguard/x$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/umeng/message/proguard/x$2;-><init>(Lcom/umeng/message/proguard/x;Ljava/lang/String;Lcom/umeng/message/inapp/IUmengInAppMessageCallback;)V

    .line 148
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->b(Ljava/lang/Runnable;)V

    return-void
.end method
