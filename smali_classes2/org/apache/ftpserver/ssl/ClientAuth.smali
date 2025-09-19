.class public final enum Lorg/apache/ftpserver/ssl/ClientAuth;
.super Ljava/lang/Enum;
.source "ClientAuth.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/apache/ftpserver/ssl/ClientAuth;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/apache/ftpserver/ssl/ClientAuth;

.field public static final enum NEED:Lorg/apache/ftpserver/ssl/ClientAuth;

.field public static final enum NONE:Lorg/apache/ftpserver/ssl/ClientAuth;

.field public static final enum WANT:Lorg/apache/ftpserver/ssl/ClientAuth;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 30
    new-instance v0, Lorg/apache/ftpserver/ssl/ClientAuth;

    const/4 v1, 0x0

    const-string v2, "NEED"

    invoke-direct {v0, v2, v1}, Lorg/apache/ftpserver/ssl/ClientAuth;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/ftpserver/ssl/ClientAuth;->NEED:Lorg/apache/ftpserver/ssl/ClientAuth;

    .line 35
    new-instance v0, Lorg/apache/ftpserver/ssl/ClientAuth;

    const/4 v2, 0x1

    const-string v3, "WANT"

    invoke-direct {v0, v3, v2}, Lorg/apache/ftpserver/ssl/ClientAuth;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/ftpserver/ssl/ClientAuth;->WANT:Lorg/apache/ftpserver/ssl/ClientAuth;

    .line 40
    new-instance v0, Lorg/apache/ftpserver/ssl/ClientAuth;

    const/4 v3, 0x2

    const-string v4, "NONE"

    invoke-direct {v0, v4, v3}, Lorg/apache/ftpserver/ssl/ClientAuth;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/ftpserver/ssl/ClientAuth;->NONE:Lorg/apache/ftpserver/ssl/ClientAuth;

    const/4 v0, 0x3

    new-array v0, v0, [Lorg/apache/ftpserver/ssl/ClientAuth;

    .line 25
    sget-object v4, Lorg/apache/ftpserver/ssl/ClientAuth;->NEED:Lorg/apache/ftpserver/ssl/ClientAuth;

    aput-object v4, v0, v1

    sget-object v1, Lorg/apache/ftpserver/ssl/ClientAuth;->WANT:Lorg/apache/ftpserver/ssl/ClientAuth;

    aput-object v1, v0, v2

    sget-object v1, Lorg/apache/ftpserver/ssl/ClientAuth;->NONE:Lorg/apache/ftpserver/ssl/ClientAuth;

    aput-object v1, v0, v3

    sput-object v0, Lorg/apache/ftpserver/ssl/ClientAuth;->$VALUES:[Lorg/apache/ftpserver/ssl/ClientAuth;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/apache/ftpserver/ssl/ClientAuth;
    .locals 1

    .line 25
    const-class v0, Lorg/apache/ftpserver/ssl/ClientAuth;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/apache/ftpserver/ssl/ClientAuth;

    return-object p0
.end method

.method public static values()[Lorg/apache/ftpserver/ssl/ClientAuth;
    .locals 1

    .line 25
    sget-object v0, Lorg/apache/ftpserver/ssl/ClientAuth;->$VALUES:[Lorg/apache/ftpserver/ssl/ClientAuth;

    invoke-virtual {v0}, [Lorg/apache/ftpserver/ssl/ClientAuth;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/apache/ftpserver/ssl/ClientAuth;

    return-object v0
.end method
