.class public Lorg/apache/tools/ant/input/SecureInputHandler;
.super Lorg/apache/tools/ant/input/DefaultInputHandler;
.source "SecureInputHandler.java"


# static fields
.field static synthetic array$Ljava$lang$Object:Ljava/lang/Class;

.field static synthetic class$java$lang$String:Ljava/lang/Class;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lorg/apache/tools/ant/input/DefaultInputHandler;-><init>()V

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 49
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public handleInput(Lorg/apache/tools/ant/input/InputRequest;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 43
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/input/SecureInputHandler;->getPrompt(Lorg/apache/tools/ant/input/InputRequest;)Ljava/lang/String;

    move-result-object v6

    :try_start_0
    const-string v0, "java.lang.System"

    .line 45
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "console"

    .line 46
    invoke-static {v0, v1}, Lorg/apache/tools/ant/util/ReflectUtil;->invokeStatic(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    :cond_0
    const-string v1, "readPassword"

    .line 48
    sget-object v0, Lorg/apache/tools/ant/input/SecureInputHandler;->class$java$lang$String:Ljava/lang/Class;

    if-nez v0, :cond_1

    const-string v0, "java.lang.String"

    invoke-static {v0}, Lorg/apache/tools/ant/input/SecureInputHandler;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/input/SecureInputHandler;->class$java$lang$String:Ljava/lang/Class;

    goto :goto_0

    :cond_1
    sget-object v0, Lorg/apache/tools/ant/input/SecureInputHandler;->class$java$lang$String:Ljava/lang/Class;

    :goto_0
    move-object v2, v0

    sget-object v0, Lorg/apache/tools/ant/input/SecureInputHandler;->array$Ljava$lang$Object:Ljava/lang/Class;

    if-nez v0, :cond_2

    const-string v0, "[Ljava.lang.Object;"

    invoke-static {v0}, Lorg/apache/tools/ant/input/SecureInputHandler;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/input/SecureInputHandler;->array$Ljava$lang$Object:Ljava/lang/Class;

    goto :goto_1

    :cond_2
    sget-object v0, Lorg/apache/tools/ant/input/SecureInputHandler;->array$Ljava$lang$Object:Ljava/lang/Class;

    :goto_1
    move-object v4, v0

    const/4 v0, 0x0

    move-object v5, v0

    check-cast v5, [Ljava/lang/Object;

    move-object v0, v7

    move-object v3, v6

    invoke-static/range {v0 .. v5}, Lorg/apache/tools/ant/util/ReflectUtil;->invoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    check-cast v0, [C

    .line 51
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/input/InputRequest;->setInput(Ljava/lang/String;)V

    const/16 v1, 0x20

    .line 53
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([CC)V

    .line 54
    invoke-virtual {p1}, Lorg/apache/tools/ant/input/InputRequest;->isInputValid()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 57
    :catch_0
    invoke-super {p0, p1}, Lorg/apache/tools/ant/input/DefaultInputHandler;->handleInput(Lorg/apache/tools/ant/input/InputRequest;)V

    :goto_2
    return-void
.end method
