.class public Lcom/umeng/message/common/inter/ITagManager$Result;
.super Ljava/lang/Object;
.source "ITagManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/message/common/inter/ITagManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Result"
.end annotation


# instance fields
.field private a:I

.field public errors:Ljava/lang/String;

.field public interval:J

.field public jsonString:Ljava/lang/String;

.field public last_requestTime:J

.field public msg:Ljava/lang/String;

.field public remain:I

.field public status:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "fail"

    .line 38
    iput-object v0, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->status:Ljava/lang/String;

    const/4 v0, 0x0

    .line 43
    iput v0, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->a:I

    const-string v1, ""

    .line 45
    iput-object v1, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->msg:Ljava/lang/String;

    .line 50
    iput v0, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->remain:I

    const-wide/16 v2, 0x0

    .line 55
    iput-wide v2, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->interval:J

    .line 60
    iput-object v1, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->errors:Ljava/lang/String;

    .line 62
    iput-wide v2, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->last_requestTime:J

    .line 64
    iput-object v1, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->jsonString:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;Z)V
    .locals 8

    const-string v0, "last_requestTime"

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v1, "fail"

    .line 38
    iput-object v1, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->status:Ljava/lang/String;

    const/4 v2, 0x0

    .line 43
    iput v2, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->a:I

    const-string v3, ""

    .line 45
    iput-object v3, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->msg:Ljava/lang/String;

    .line 50
    iput v2, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->remain:I

    const-wide/16 v4, 0x0

    .line 55
    iput-wide v4, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->interval:J

    .line 60
    iput-object v3, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->errors:Ljava/lang/String;

    .line 62
    iput-wide v4, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->last_requestTime:J

    .line 64
    iput-object v3, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->jsonString:Ljava/lang/String;

    const-string v6, "interval"

    const-string v7, "remain"

    if-nez p2, :cond_1

    :try_start_0
    const-string p2, "success"

    .line 92
    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->status:Ljava/lang/String;

    .line 93
    invoke-virtual {p1, v7, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->remain:I

    .line 94
    invoke-virtual {p1, v6, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    iput-wide v6, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->interval:J

    const-string p2, "errors"

    .line 95
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->errors:Ljava/lang/String;

    .line 97
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 98
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p1, v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto :goto_0

    .line 100
    :cond_0
    invoke-virtual {p1, v0, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->last_requestTime:J

    goto :goto_0

    :cond_1
    const-string p2, "code"

    .line 103
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->a:I

    const-string p2, "msg"

    .line 104
    invoke-virtual {p1, p2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->msg:Ljava/lang/String;

    const-string p2, "status"

    const-string v0, "false"

    .line 105
    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->status:Ljava/lang/String;

    .line 106
    invoke-virtual {p1, v6, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->interval:J

    const-string p2, "timestamp"

    .line 107
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, p2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->last_requestTime:J

    const-string p2, "data"

    .line 108
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 110
    invoke-virtual {p2, v7, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->remain:I

    .line 114
    :cond_2
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->jsonString:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "Json error."

    aput-object p2, p1, v2

    const-string p2, "ITagManager.Result"

    .line 116
    invoke-static {p2, p1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1
    return-void
.end method


# virtual methods
.method public setErrors(Ljava/lang/String;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->errors:Ljava/lang/String;

    return-void
.end method

.method public setInterval(J)V
    .locals 0

    .line 75
    iput-wide p1, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->interval:J

    return-void
.end method

.method public setLast_requestTime(J)V
    .locals 0

    .line 83
    iput-wide p1, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->last_requestTime:J

    return-void
.end method

.method public setRemain(I)V
    .locals 0

    .line 71
    iput p1, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->remain:I

    return-void
.end method

.method public setStatus(Ljava/lang/String;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->status:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/umeng/message/common/inter/ITagManager$Result;->jsonString:Ljava/lang/String;

    return-object v0
.end method
