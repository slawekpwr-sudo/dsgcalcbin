.class Lcom/umeng/message/proguard/aa;
.super Ljava/lang/Object;
.source "UPushNotifyPreferences.java"


# static fields
.field private static final a:Ljava/lang/String; = "e_u"

.field private static final b:Ljava/lang/String; = "e_s"

.field private static final c:Ljava/lang/String; = "req_interval"

.field private static final d:Ljava/lang/String; = "req_ts"

.field private static final e:Ljava/lang/String; = "rep_ts"

.field private static final f:Ljava/lang/String; = "info"

.field private static final g:Ljava/lang/String; = "sync"


# instance fields
.field private final h:Lcom/umeng/message/proguard/af;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Lcom/umeng/message/proguard/af;

    const-string v1, "notify"

    invoke-direct {v0, v1}, Lcom/umeng/message/proguard/af;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    return-void
.end method

.method private h()J
    .locals 4

    .line 82
    iget-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, "req_ts"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method private i()J
    .locals 4

    .line 97
    iget-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, "rep_ts"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method private j()J
    .locals 4

    .line 149
    iget-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, "req_interval"

    const-wide/16 v2, 0x708

    invoke-virtual {v0, v1, v2, v3}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/32 v2, 0x15180

    .line 150
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x258

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    return-wide v0
.end method


# virtual methods
.method public a(J)V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, "req_ts"

    invoke-virtual {v0, v1, p1, p2}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;J)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 115
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-static {p1}, Lcom/umeng/message/proguard/i;->d([B)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p1

    .line 119
    :catch_0
    :cond_0
    iget-object p1, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, "info"

    invoke-virtual {p1, v1, v0}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Z)V
    .locals 2

    .line 31
    iget-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, "e_u"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method public a()Z
    .locals 3

    .line 38
    iget-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, "e_u"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public b(J)V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, "rep_ts"

    invoke-virtual {v0, v1, p1, p2}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;J)V

    return-void
.end method

.method public b(Z)V
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, "e_s"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method public b()Z
    .locals 3

    .line 53
    iget-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, "e_s"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public c(J)V
    .locals 2

    .line 141
    iget-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, "req_interval"

    invoke-virtual {v0, v1, p1, p2}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;J)V

    return-void
.end method

.method public c(Z)V
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, "sync"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method public c()Z
    .locals 5

    .line 60
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p0}, Lcom/umeng/message/proguard/aa;->h()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    invoke-direct {p0}, Lcom/umeng/message/proguard/aa;->j()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public d()Z
    .locals 5

    .line 68
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p0}, Lcom/umeng/message/proguard/aa;->h()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/32 v2, 0x5265c00

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public e()Z
    .locals 5

    .line 105
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p0}, Lcom/umeng/message/proguard/aa;->i()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public f()Ljava/lang/String;
    .locals 3

    .line 126
    iget-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, ""

    const-string v2, "info"

    invoke-virtual {v0, v2, v1}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 127
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 129
    :try_start_0
    new-instance v2, Ljava/lang/String;

    invoke-static {v0}, Lcom/umeng/message/proguard/i;->a(Ljava/lang/String;)[B

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    :cond_0
    return-object v1
.end method

.method public g()Z
    .locals 3

    .line 164
    iget-object v0, p0, Lcom/umeng/message/proguard/aa;->h:Lcom/umeng/message/proguard/af;

    const-string v1, "sync"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method
