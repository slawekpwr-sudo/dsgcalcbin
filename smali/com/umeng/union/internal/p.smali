.class public Lcom/umeng/union/internal/p;
.super Ljava/lang/Object;
.source "UMAdSlot.java"


# instance fields
.field private final a:Lcom/umeng/union/api/UMUnionApi$AdType;

.field private final b:Lorg/json/JSONObject;

.field private c:Ljava/lang/String;

.field private final d:I


# direct methods
.method public constructor <init>(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    .line 7
    iput-object p1, p0, Lcom/umeng/union/internal/p;->a:Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 p1, -0x1

    .line 8
    iput p1, p0, Lcom/umeng/union/internal/p;->d:I

    .line 9
    iput-object p2, p0, Lcom/umeng/union/internal/p;->c:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v0, "code"

    const/4 v1, -0x1

    .line 3
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/umeng/union/internal/p;->d:I

    .line 4
    invoke-static {p0}, Lcom/umeng/union/internal/e;->a(Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/union/internal/p;->a:Lcom/umeng/union/api/UMUnionApi$AdType;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "after_clk"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public b()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/umeng/union/internal/p;->d:I

    return v0
.end method

.method public c()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "content"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public d()Lorg/json/JSONObject;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "dl"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->c:Ljava/lang/String;

    return-object v0
.end method

.method public g()J
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "exposed_duration"

    const-wide/16 v2, -0x1

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public h()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const/16 v1, 0x1388

    const-string v2, "imp_jg"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public i()J
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "fd"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public j()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "icon"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public k()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "image"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public l()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "lp"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public m()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "price"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public n()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "sid"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public o()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "splash_tm"

    const/16 v2, 0x1388

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0xbb8

    .line 2
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public p()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "style"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public q()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "pkg_name"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public r()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const-string v1, "title"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public s()Lcom/umeng/union/api/UMUnionApi$AdType;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->a:Lcom/umeng/union/api/UMUnionApi$AdType;

    return-object v0
.end method

.method public t()Z
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const/4 v1, 0x0

    const-string v2, "ic"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public u()Z
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const/4 v1, 0x1

    const-string v2, "h5_in_app"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public v()Z
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const/4 v1, 0x1

    const-string v2, "shake"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public w()Z
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/p;->b:Lorg/json/JSONObject;

    const/4 v1, 0x0

    const-string v2, "f_close"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method
