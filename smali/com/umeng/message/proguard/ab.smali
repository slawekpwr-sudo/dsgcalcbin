.class public Lcom/umeng/message/proguard/ab;
.super Ljava/lang/Object;
.source "MessageProviderConst.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/message/proguard/ab$a;
    }
.end annotation


# static fields
.field public static final a:Ljava/lang/String;

.field public static final b:Landroid/net/Uri;

.field public static final c:Landroid/net/Uri;

.field public static final d:Landroid/net/Uri;

.field public static final e:Landroid/net/Uri;

.field public static final f:Landroid/net/Uri;

.field public static final g:Landroid/net/Uri;

.field public static final h:Landroid/net/Uri;

.field public static final i:Landroid/net/Uri;

.field public static final j:Landroid/net/Uri;

.field public static final k:Landroid/net/Uri;

.field public static final l:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".umeng.message"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/ab;->a:Ljava/lang/String;

    const-string v0, "MessageStores"

    .line 28
    invoke-static {v0}, Lcom/umeng/message/proguard/ab;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/ab;->b:Landroid/net/Uri;

    const-string v0, "MsgSp"

    .line 29
    invoke-static {v0}, Lcom/umeng/message/proguard/ab;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/ab;->c:Landroid/net/Uri;

    const-string v0, "UnionUa"

    .line 30
    invoke-static {v0}, Lcom/umeng/message/proguard/ab;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/ab;->d:Landroid/net/Uri;

    const-string v0, "MsgAlias"

    .line 31
    invoke-static {v0}, Lcom/umeng/message/proguard/ab;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/ab;->e:Landroid/net/Uri;

    const-string v0, "MsgAliasDeleteAll"

    .line 32
    invoke-static {v0}, Lcom/umeng/message/proguard/ab;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/ab;->f:Landroid/net/Uri;

    const-string v0, "MsgLogStores"

    .line 33
    invoke-static {v0}, Lcom/umeng/message/proguard/ab;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/ab;->g:Landroid/net/Uri;

    const-string v0, "MsgLogIdTypeStores"

    .line 34
    invoke-static {v0}, Lcom/umeng/message/proguard/ab;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/ab;->h:Landroid/net/Uri;

    const-string v0, "MsgLogStoreForAgoos"

    .line 35
    invoke-static {v0}, Lcom/umeng/message/proguard/ab;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/ab;->i:Landroid/net/Uri;

    const-string v0, "MsgLogIdTypeStoreForAgoos"

    .line 36
    invoke-static {v0}, Lcom/umeng/message/proguard/ab;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/ab;->j:Landroid/net/Uri;

    const-string v0, "MsgConfigInfos"

    .line 37
    invoke-static {v0}, Lcom/umeng/message/proguard/ab;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/ab;->k:Landroid/net/Uri;

    const-string v0, "InAppLogStores"

    .line 38
    invoke-static {v0}, Lcom/umeng/message/proguard/ab;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/ab;->l:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/lang/String;)Landroid/net/Uri;
    .locals 2

    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/umeng/message/proguard/ab;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method
