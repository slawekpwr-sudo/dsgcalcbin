.class public Lcom/ta/utdid2/b/a/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:Landroid/content/SharedPreferences$Editor;

.field private a:Landroid/content/SharedPreferences;

.field private a:Ljava/lang/String;

.field private e:Z

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p2, ""

    .line 15
    iput-object p2, p0, Lcom/ta/utdid2/b/a/a;->a:Ljava/lang/String;

    const/4 p2, 0x0

    .line 16
    iput-object p2, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences;

    .line 17
    iput-object p2, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences$Editor;

    .line 18
    iput-object p2, p0, Lcom/ta/utdid2/b/a/a;->mContext:Landroid/content/Context;

    const/4 p2, 0x0

    .line 19
    iput-boolean p2, p0, Lcom/ta/utdid2/b/a/a;->e:Z

    .line 23
    iput-boolean p5, p0, Lcom/ta/utdid2/b/a/a;->e:Z

    .line 24
    iput-object p3, p0, Lcom/ta/utdid2/b/a/a;->a:Ljava/lang/String;

    .line 25
    iput-object p1, p0, Lcom/ta/utdid2/b/a/a;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_0

    .line 28
    invoke-virtual {p1, p3, p2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences;

    :cond_0
    return-void
.end method

.method private a()V
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences$Editor;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    .line 34
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iput-object v0, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences$Editor;

    :cond_0
    return-void
.end method


# virtual methods
.method public commit()Z
    .locals 5

    .line 112
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 113
    iget-object v2, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences$Editor;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 114
    iget-boolean v4, p0, Lcom/ta/utdid2/b/a/a;->e:Z

    if-nez v4, :cond_0

    .line 115
    iget-object v4, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences;

    if-eqz v4, :cond_0

    const-string v4, "t"

    .line 116
    invoke-interface {v2, v4, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 119
    :cond_0
    iget-object v0, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 123
    :goto_0
    iget-object v1, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_2

    .line 124
    iget-object v1, p0, Lcom/ta/utdid2/b/a/a;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_2

    .line 125
    iget-object v2, p0, Lcom/ta/utdid2/b/a/a;->a:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences;

    :cond_2
    return v0
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences;

    const-string v1, ""

    if-eqz v0, :cond_0

    .line 134
    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 135
    invoke-static {p1}, Lcom/ta/utdid2/a/a/f;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    return-object v1
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 75
    invoke-static {p1}, Lcom/ta/utdid2/a/a/f;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "t"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 76
    invoke-direct {p0}, Lcom/ta/utdid2/b/a/a;->a()V

    .line 77
    iget-object v0, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_0

    .line 78
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_0
    return-void
.end method

.method public remove(Ljava/lang/String;)V
    .locals 1

    .line 84
    invoke-static {p1}, Lcom/ta/utdid2/a/a/f;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "t"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 85
    invoke-direct {p0}, Lcom/ta/utdid2/b/a/a;->a()V

    .line 86
    iget-object v0, p0, Lcom/ta/utdid2/b/a/a;->a:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_0

    .line 87
    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_0
    return-void
.end method
