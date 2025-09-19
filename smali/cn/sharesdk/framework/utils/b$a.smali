.class public final enum Lcn/sharesdk/framework/utils/b$a;
.super Ljava/lang/Enum;
.source "Oauth1Signer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/sharesdk/framework/utils/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/sharesdk/framework/utils/b$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcn/sharesdk/framework/utils/b$a;

.field public static final enum b:Lcn/sharesdk/framework/utils/b$a;

.field private static final synthetic c:[Lcn/sharesdk/framework/utils/b$a;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 197
    new-instance v0, Lcn/sharesdk/framework/utils/b$a;

    const/4 v1, 0x0

    const-string v2, "HMAC_SHA1"

    invoke-direct {v0, v2, v1}, Lcn/sharesdk/framework/utils/b$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/sharesdk/framework/utils/b$a;->a:Lcn/sharesdk/framework/utils/b$a;

    new-instance v0, Lcn/sharesdk/framework/utils/b$a;

    const/4 v2, 0x1

    const-string v3, "PLAINTEXT"

    invoke-direct {v0, v3, v2}, Lcn/sharesdk/framework/utils/b$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/sharesdk/framework/utils/b$a;->b:Lcn/sharesdk/framework/utils/b$a;

    const/4 v0, 0x2

    new-array v0, v0, [Lcn/sharesdk/framework/utils/b$a;

    .line 196
    sget-object v3, Lcn/sharesdk/framework/utils/b$a;->a:Lcn/sharesdk/framework/utils/b$a;

    aput-object v3, v0, v1

    sget-object v1, Lcn/sharesdk/framework/utils/b$a;->b:Lcn/sharesdk/framework/utils/b$a;

    aput-object v1, v0, v2

    sput-object v0, Lcn/sharesdk/framework/utils/b$a;->c:[Lcn/sharesdk/framework/utils/b$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 196
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/sharesdk/framework/utils/b$a;
    .locals 1

    .line 196
    const-class v0, Lcn/sharesdk/framework/utils/b$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/sharesdk/framework/utils/b$a;

    return-object p0
.end method

.method public static values()[Lcn/sharesdk/framework/utils/b$a;
    .locals 1

    .line 196
    sget-object v0, Lcn/sharesdk/framework/utils/b$a;->c:[Lcn/sharesdk/framework/utils/b$a;

    invoke-virtual {v0}, [Lcn/sharesdk/framework/utils/b$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/sharesdk/framework/utils/b$a;

    return-object v0
.end method
