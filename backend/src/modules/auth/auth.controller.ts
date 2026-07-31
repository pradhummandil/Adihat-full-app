import { Controller, Post, Body, Headers, UnauthorizedException } from '@nestjs/common';
import { ApiTags, ApiOperation, ApiBearerAuth } from '@nestjs/swagger';
import { AuthService } from './auth.service';

@ApiTags('Authentication Services')
@Controller('auth')
export class AuthController {
  constructor(private readonly authService: AuthService) {}

  @Post('verify')
  @ApiBearerAuth()
  @ApiOperation({ summary: 'Verify Firebase ID Token & Return Authenticated User Profile' })
  async verifyToken(
    @Headers('authorization') authHeader: string,
    @Body() body: { token?: string },
  ) {
    let token = body.token;
    if (!token && authHeader && authHeader.startsWith('Bearer ')) {
      token = authHeader.substring(7);
    }

    if (!token) {
      throw new UnauthorizedException('Bearer ID Token is required.');
    }

    const userProfile = await this.authService.verifyFirebaseToken(token);
    return userProfile;
  }
}
