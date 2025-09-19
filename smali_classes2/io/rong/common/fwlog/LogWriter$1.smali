.class Lio/rong/common/fwlog/LogWriter$1;
.super Ljava/lang/Object;
.source "LogWriter.java"

# interfaces
.implements Lio/rong/common/fwlog/LogEntity$IUploadCacheListHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/common/fwlog/LogWriter;->flush(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/common/fwlog/LogWriter;

.field final synthetic val$appKey:Ljava/lang/String;

.field final synthetic val$sdkVer:Ljava/lang/String;

.field final synthetic val$token:Ljava/lang/String;

.field final synthetic val$userId:Ljava/lang/String;

.field final synthetic val$zipFilename:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/common/fwlog/LogWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lio/rong/common/fwlog/LogWriter$1;->this$0:Lio/rong/common/fwlog/LogWriter;

    iput-object p2, p0, Lio/rong/common/fwlog/LogWriter$1;->val$zipFilename:Ljava/lang/String;

    iput-object p3, p0, Lio/rong/common/fwlog/LogWriter$1;->val$sdkVer:Ljava/lang/String;

    iput-object p4, p0, Lio/rong/common/fwlog/LogWriter$1;->val$appKey:Ljava/lang/String;

    iput-object p5, p0, Lio/rong/common/fwlog/LogWriter$1;->val$userId:Ljava/lang/String;

    iput-object p6, p0, Lio/rong/common/fwlog/LogWriter$1;->val$token:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public process(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .locals 6

    if-nez p1, :cond_0

    .line 81
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 83
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "filename"

    .line 85
    iget-object v2, p0, Lio/rong/common/fwlog/LogWriter$1;->val$zipFilename:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "sdkVer"

    .line 86
    iget-object v2, p0, Lio/rong/common/fwlog/LogWriter$1;->val$sdkVer:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "appKey"

    .line 87
    iget-object v2, p0, Lio/rong/common/fwlog/LogWriter$1;->val$appKey:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "userId"

    .line 88
    iget-object v2, p0, Lio/rong/common/fwlog/LogWriter$1;->val$userId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "token"

    .line 89
    iget-object v2, p0, Lio/rong/common/fwlog/LogWriter$1;->val$token:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 90
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x1

    const/16 v2, 0x200

    .line 92
    invoke-static {v0}, Lio/rong/common/fwlog/FwLog;->stackToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    const-string v5, "G-crash-E"

    invoke-static {v1, v2, v5, v3, v4}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 93
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object p1
.end method
