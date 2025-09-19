.class public Lcom/taobao/agoo/a/a/a;
.super Lcom/taobao/agoo/a/a/b;
.source "Taobao"


# static fields
.field public static final JSON_CMD_REMOVEALIAS:Ljava/lang/String; = "removeAlias"

.field public static final JSON_CMD_REMOVEALLALIAS:Ljava/lang/String; = "unbindAllAlias"

.field public static final JSON_CMD_SETALIAS:Ljava/lang/String; = "setAlias"

.field public static final JSON_PUSH_USER_TOKEN:Ljava/lang/String; = "pushAliasToken"


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lcom/taobao/agoo/a/a/b;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)[B
    .locals 1

    .line 53
    new-instance v0, Lcom/taobao/agoo/a/a/a;

    invoke-direct {v0}, Lcom/taobao/agoo/a/a/a;-><init>()V

    .line 54
    iput-object p0, v0, Lcom/taobao/agoo/a/a/a;->a:Ljava/lang/String;

    .line 55
    iput-object p1, v0, Lcom/taobao/agoo/a/a/a;->b:Ljava/lang/String;

    const-string/jumbo p0, "unbindAllAlias"

    .line 56
    iput-object p0, v0, Lcom/taobao/agoo/a/a/a;->e:Ljava/lang/String;

    .line 57
    invoke-virtual {v0}, Lcom/taobao/agoo/a/a/a;->a()[B

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B
    .locals 1

    .line 44
    new-instance v0, Lcom/taobao/agoo/a/a/a;

    invoke-direct {v0}, Lcom/taobao/agoo/a/a/a;-><init>()V

    .line 45
    iput-object p0, v0, Lcom/taobao/agoo/a/a/a;->a:Ljava/lang/String;

    .line 46
    iput-object p1, v0, Lcom/taobao/agoo/a/a/a;->b:Ljava/lang/String;

    .line 47
    iput-object p2, v0, Lcom/taobao/agoo/a/a/a;->c:Ljava/lang/String;

    const-string p0, "setAlias"

    .line 48
    iput-object p0, v0, Lcom/taobao/agoo/a/a/a;->e:Ljava/lang/String;

    .line 49
    invoke-virtual {v0}, Lcom/taobao/agoo/a/a/a;->a()[B

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B
    .locals 1

    .line 61
    new-instance v0, Lcom/taobao/agoo/a/a/a;

    invoke-direct {v0}, Lcom/taobao/agoo/a/a/a;-><init>()V

    .line 62
    iput-object p0, v0, Lcom/taobao/agoo/a/a/a;->a:Ljava/lang/String;

    .line 63
    iput-object p1, v0, Lcom/taobao/agoo/a/a/a;->b:Ljava/lang/String;

    .line 64
    iput-object p2, v0, Lcom/taobao/agoo/a/a/a;->d:Ljava/lang/String;

    const-string p0, "removeAlias"

    .line 65
    iput-object p0, v0, Lcom/taobao/agoo/a/a/a;->e:Ljava/lang/String;

    .line 66
    invoke-virtual {v0}, Lcom/taobao/agoo/a/a/a;->a()[B

    move-result-object p0

    return-object p0
.end method

.method public static c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B
    .locals 1

    .line 70
    new-instance v0, Lcom/taobao/agoo/a/a/a;

    invoke-direct {v0}, Lcom/taobao/agoo/a/a/a;-><init>()V

    .line 71
    iput-object p0, v0, Lcom/taobao/agoo/a/a/a;->a:Ljava/lang/String;

    .line 72
    iput-object p1, v0, Lcom/taobao/agoo/a/a/a;->b:Ljava/lang/String;

    .line 73
    iput-object p2, v0, Lcom/taobao/agoo/a/a/a;->c:Ljava/lang/String;

    const-string p0, "removeAlias"

    .line 74
    iput-object p0, v0, Lcom/taobao/agoo/a/a/a;->e:Ljava/lang/String;

    .line 75
    invoke-virtual {v0}, Lcom/taobao/agoo/a/a/a;->a()[B

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a()[B
    .locals 6

    const-string v0, "buildData"

    const-string v1, "AliasDO"

    const/4 v2, 0x0

    .line 27
    :try_start_0
    new-instance v3, Lcom/taobao/accs/utl/q$a;

    invoke-direct {v3}, Lcom/taobao/accs/utl/q$a;-><init>()V

    const-string v4, "cmd"

    iget-object v5, p0, Lcom/taobao/agoo/a/a/a;->e:Ljava/lang/String;

    .line 28
    invoke-virtual {v3, v4, v5}, Lcom/taobao/accs/utl/q$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/accs/utl/q$a;

    move-result-object v3

    const-string v4, "appKey"

    iget-object v5, p0, Lcom/taobao/agoo/a/a/a;->a:Ljava/lang/String;

    .line 29
    invoke-virtual {v3, v4, v5}, Lcom/taobao/accs/utl/q$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/accs/utl/q$a;

    move-result-object v3

    const-string v4, "deviceId"

    iget-object v5, p0, Lcom/taobao/agoo/a/a/a;->b:Ljava/lang/String;

    .line 30
    invoke-virtual {v3, v4, v5}, Lcom/taobao/accs/utl/q$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/accs/utl/q$a;

    move-result-object v3

    const-string v4, "alias"

    iget-object v5, p0, Lcom/taobao/agoo/a/a/a;->c:Ljava/lang/String;

    .line 31
    invoke-virtual {v3, v4, v5}, Lcom/taobao/accs/utl/q$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/accs/utl/q$a;

    move-result-object v3

    const-string v4, "pushAliasToken"

    iget-object v5, p0, Lcom/taobao/agoo/a/a/a;->d:Ljava/lang/String;

    .line 32
    invoke-virtual {v3, v4, v5}, Lcom/taobao/accs/utl/q$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/accs/utl/q$a;

    move-result-object v3

    .line 33
    invoke-virtual {v3}, Lcom/taobao/accs/utl/q$a;->a()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const-string v5, "data"

    aput-object v5, v4, v2

    const/4 v5, 0x1

    aput-object v3, v4, v5

    .line 34
    invoke-static {v1, v0, v4}, Lcom/taobao/accs/utl/ALog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string/jumbo v4, "utf-8"

    .line 35
    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    new-array v2, v2, [Ljava/lang/Object;

    .line 37
    invoke-static {v1, v0, v3, v2}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method
